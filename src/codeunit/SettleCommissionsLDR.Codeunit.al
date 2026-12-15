codeunit 52001 "SettleCommissions_LDR"
{
    TableNo = "Salesperson/Purchaser";

    trigger OnRun()
    begin
        Clear(ImporteTotal2);
        Clear(Avisos2);
        Clear(SettlementNo2);

        LiquidacionRealizada2 := LiquidarVendedor(Rec.Code, FechaHasta2, CrearFactura2, ImporteTotal2, Avisos2);
    end;

    procedure SetParametros(
    NuevaFechaHasta: Date;
    NuevaCrearFactura: Boolean)
    begin
        FechaHasta2 := NuevaFechaHasta;
        CrearFactura2 := NuevaCrearFactura;

        Clear(ImporteTotal2);
        Clear(Avisos2);
        Clear(SettlementNo2);
        Clear(LiquidacionRealizada2);
    end;

    procedure GetResultado(
        var LiquidacionRealizada: Boolean;
        var ImporteTotal: Decimal;
        var Avisos: Integer;
        var SettlementNo: Code[20])
    begin
        LiquidacionRealizada := LiquidacionRealizada2;
        ImporteTotal := ImporteTotal2;
        Avisos := Avisos2;
        SettlementNo := SettlementNo2;
    end;

    procedure LiquidarVendedor(SalespersonCode: Code[20]; FechaHasta: Date; CrearFactura: Boolean; var ImporteTotal: Decimal; var Avisos: Integer): Boolean
    var
        CommissionEntry: Record "Commission Entry_LDR";
        Settlement: Record "Commission Settlement_LDR";
    begin
        CommissionEntry.SetRange("Salesperson Code", SalespersonCode);
        CommissionEntry.SetRange(Liquidated, false);
        CommissionEntry.SetFilter("Posting Date", '<=%1', FechaHasta);

        if CommissionEntry.IsEmpty() then
            exit(false);

        Settlement.Init();
        Settlement."Salesperson Code" := SalespersonCode;
        Settlement."Settlement Date" := WorkDate();
        Settlement."Up To Date" := FechaHasta;
        Settlement.Insert(true);
        SettlementNo2 := Settlement."No.";

        CommissionEntry.ModifyAll("Liquidation No.", Settlement."No.");
        CommissionEntry.ModifyAll(Liquidated, true);

        Settlement.CalcFields("Total Amount (LCY)");
        ImporteTotal += Settlement."Total Amount (LCY)";

        if CrearFactura then
            if not CrearFacturaCompra(Settlement) then
                Avisos += 1;

        exit(true);
    end;


    procedure CrearFacturaCompra(var Settlement: Record "Commission Settlement_LDR"): Boolean
    var
        Salesperson: Record "Salesperson/Purchaser";
        SalesSetup: Record "Sales & Receivables Setup";
        PurchHeader: Record "Purchase Header";
        PurchLine: Record "Purchase Line";
        Vendor: Record Vendor;
    begin
        Salesperson.Get(Settlement."Salesperson Code");

        if (Salesperson."N Proveedor_LDR" = '') or (Settlement."Total Amount (LCY)" <= 0) then
            exit(false);

        Vendor.Get(Salesperson."N Proveedor_LDR");
        if Vendor.Blocked <> Vendor.Blocked::" " then
            exit(false);

        SalesSetup.Get();

        PurchHeader.Init();
        PurchHeader."Document Type" := PurchHeader."Document Type"::Invoice;
        PurchHeader.Insert(true);
        PurchHeader.Validate("Buy-from Vendor No.", Salesperson."N Proveedor_LDR");
        PurchHeader.Validate("Vendor Invoice No.", Settlement."No.");
        PurchHeader.Modify(true);

        PurchLine.Init();
        PurchLine."Document Type" := PurchHeader."Document Type";
        PurchLine."Document No." := PurchHeader."No.";
        PurchLine."Line No." := 10000;
        PurchLine.Insert(true);
        PurchLine.Validate(Type, PurchLine.Type::"G/L Account");
        PurchLine.Validate("No.", SalesSetup."Cuenta comisiones_LDR");
        PurchLine.Validate(Quantity, 1);
        PurchLine.Validate("Direct Unit Cost", Settlement."Total Amount (LCY)");
        PurchLine.Modify(true);

        Settlement."Purchase Invoice No." := PurchHeader."No.";
        Settlement.Modify();
        exit(true);
    end;


    procedure DeshacerLiquidacion(var Settlement: Record "Commission Settlement_LDR")
    var
        PurchHeader: Record "Purchase Header";
        PurchInvHeader: Record "Purch. Inv. Header";
        CommissionEntry: Record "Commission Entry_LDR";
        FacturaEncontrada: Boolean;
    begin
        if Settlement."Purchase Invoice No." <> '' then begin
            FacturaEncontrada := PurchHeader.Get(PurchHeader."Document Type"::Invoice, Settlement."Purchase Invoice No.");
            if not FacturaEncontrada then begin
                // No está sin registrar: ¿está registrada o la borraron a mano?
                PurchInvHeader.SetRange("Pre-Assigned No.", Settlement."Purchase Invoice No.");
                if not PurchInvHeader.IsEmpty() then
                    Error(InvoicePostedErr, Settlement."Purchase Invoice No.");
                // Si llega aquí, la borraron a mano: se puede deshacer
            end;
        end;

        if not Confirm(UndoQst, false, Settlement."No.") then
            exit;

        if FacturaEncontrada then
            PurchHeader.Delete(true);

        CommissionEntry.SetRange("Liquidation No.", Settlement."No.");
        CommissionEntry.ModifyAll(Liquidated, false);
        CommissionEntry.ModifyAll("Liquidation No.", '');

        Settlement.Delete(true);
    end;

    var
        FechaHasta2: Date;
        CrearFactura2: Boolean;
        ImporteTotal2: Decimal;
        Avisos2: Integer;
        SettlementNo2: Code[20];
        LiquidacionRealizada2: Boolean;
        InvoicePostedErr: Label 'Purchase invoice %1 is already posted.', Comment = 'ESP="La factura de compra %1 ya está registrada." %1 = purchase invoice no.';
        UndoQst: Label 'Do you want to undo settlement %1?', Comment = 'ESP="¿Desea deshacer la liquidación %1?" %1 = settlement no.';

}
