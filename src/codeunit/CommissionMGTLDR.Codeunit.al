codeunit 52000 "Commission MGT_LDR"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterSalesInvLineInsert, '', false, false)]
    local procedure "Sales-Post_OnAfterSalesInvLineInsert"(var SalesInvLine: Record "Sales Invoice Line"; SalesInvHeader: Record "Sales Invoice Header"; SalesLine: Record "Sales Line"; ItemLedgShptEntryNo: Integer; WhseShip: Boolean; WhseReceive: Boolean; CommitIsSuppressed: Boolean; var SalesHeader: Record "Sales Header"; var TempItemChargeAssgntSales: Record "Item Charge Assignment (Sales)" temporary; var TempWhseShptHeader: Record "Warehouse Shipment Header" temporary; var TempWhseRcptHeader: Record "Warehouse Receipt Header" temporary; PreviewMode: Boolean)
    var
    begin
        CreateInvoiceCommission(SalesInvHeader, SalesInvLine);
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterSalesCrMemoLineInsert, '', false, false)]
    local procedure "Sales-Post_OnAfterSalesCrMemoLineInsert"(var SalesCrMemoLine: Record "Sales Cr.Memo Line"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; var TempItemChargeAssgntSales: Record "Item Charge Assignment (Sales)" temporary; CommitIsSuppressed: Boolean; WhseShip: Boolean; WhseReceive: Boolean; var TempWhseShptHeader: Record "Warehouse Shipment Header" temporary; var TempWhseRcptHeader: Record "Warehouse Receipt Header" temporary)
    begin
        CreateCrMemoCommission(SalesCrMemoHeader, SalesCrMemoLine);
    end;


    [EventSubscriber(ObjectType::Page, Page::Navigate, OnAfterNavigateFindRecords, '', false, false)]
    local procedure Navigate_OnAfterNavigateFindRecords(var Sender: Page Navigate; var DocumentEntry: Record "Document Entry"; DocNoFilter: Text; PostingDateFilter: Text; var NewSourceRecVar: Variant; ExtDocNo: Code[250]; HideDialog: Boolean)
    var
        Commission: Record "Commission Entry_LDR";
    begin
        Commission.SetFilter("Document No.", DocNoFilter);
        Commission.SetFilter("Posting Date", PostingDateFilter);

        if not Commission.IsEmpty() then
            DocumentEntry.InsertIntoDocEntry(Database::"Commission Entry_LDR", Commission.TableCaption, Commission.Count());
    end;


    [EventSubscriber(ObjectType::Page, Page::Navigate, OnBeforeShowRecords, '', false, false)]
    local procedure Navigate_OnBeforeShowRecords(var Sender: Page Navigate; var TempDocumentEntry: Record "Document Entry" temporary; DocNoFilter: Text; PostingDateFilter: Text; ItemTrackingSearch: Boolean; ContactNo: Code[250]; ExtDocNo: Code[250]; var IsHandled: Boolean)
    var
        Commission: Record "Commission Entry_LDR";
    begin

        if TempDocumentEntry."Table ID" <> Database::"Commission Entry_LDR" then
            exit;

        Commission.SetFilter("Document No.", DocNoFilter);
        Commission.SetFilter("Posting Date", PostingDateFilter);
        Page.Run(Page::"Commission Entries_LDR", Commission);
        IsHandled := true;

    end;

    procedure CreateInvoiceCommission(SalesInvHeader: Record "Sales Invoice Header"; SalesInvLine: Record "Sales Invoice Line")
    var
        Item: Record Item;
        CommissionEntry: Record "Commission Entry_LDR";
        GLSetup: Record "General Ledger Setup";
        BaseAmountLCY: Decimal;
        Pct: Decimal;
    begin
        if (SalesInvLine.Type <> SalesInvLine.Type::Item) or (SalesInvLine.Quantity = 0) then
            exit;

        Item.Get(SalesInvLine."No.");
        if Item."Excluir Comision_LDR" then
            exit;

        if SalesInvHeader."Salesperson Code" = '' then
            exit;
        // Salesperson.Get(SalesInvHeader."Salesperson Code");
        // if Salesperson."Commission %" = 0 then
        //     exit;
        Pct := GetCommissionPct(SalesInvHeader."Salesperson Code", Item."Item Category Code", SalesInvHeader."Posting Date");
        if Pct = 0 then
            exit;


        GLSetup.Get();
        if SalesInvHeader."Currency Code" = '' then
            BaseAmountLCY := SalesInvLine.Amount
        else
            BaseAmountLCY := Round(SalesInvLine.Amount / SalesInvHeader."Currency Factor", GLSetup."Amount Rounding Precision");

        CommissionEntry.Init();
        CommissionEntry."Posting Date" := SalesInvHeader."Posting Date";
        CommissionEntry."Document Type" := CommissionEntry."Document Type"::Factura;
        CommissionEntry."Document No." := SalesInvHeader."No.";
        CommissionEntry."Document Line No." := SalesInvLine."Line No.";
        CommissionEntry."Salesperson Code" := SalesInvHeader."Salesperson Code";
        CommissionEntry."Customer No." := SalesInvHeader."Sell-to Customer No.";
        CommissionEntry."Item No." := SalesInvLine."No.";
        CommissionEntry."Base Amount (LCY)" := BaseAmountLCY;
        // CommissionEntry."Commission %" := Salesperson."Commission %";
        // CommissionEntry."Commission Amount (LCY)" := Round(BaseAmountLCY * Salesperson."Commission %" / 100, GLSetup."Amount Rounding Precision");
        CommissionEntry."Commission %" := Pct;
        CommissionEntry."Commission Amount (LCY)" := Round(BaseAmountLCY * Pct / 100, GLSetup."Amount Rounding Precision");

        CommissionEntry."User ID" := CopyStr(UserId(), 1, 50);
        CommissionEntry.Insert();
    end;

    procedure CreateCrMemoCommission(SalesCrMemoHeader: Record "Sales Cr.Memo Header"; SalesCrMemoLine: Record "Sales Cr.Memo Line")
    var
        Item: Record Item;
        CommissionEntry: Record "Commission Entry_LDR";
        GLSetup: Record "General Ledger Setup";
        BaseAmountLCY: Decimal;
        Pct: Decimal;
    begin
        if (SalesCrMemoLine.Type <> SalesCrMemoLine.Type::Item) or (SalesCrMemoLine.Quantity = 0) then
            exit;

        Item.Get(SalesCrMemoLine."No.");
        if Item."Excluir Comision_LDR" then
            exit;

        if SalesCrMemoHeader."Salesperson Code" = '' then
            exit;
        Pct := GetCommissionPct(SalesCrMemoHeader."Salesperson Code", Item."Item Category Code", SalesCrMemoHeader."Posting Date");
        if Pct = 0 then
            exit;

        GLSetup.Get();
        if SalesCrMemoHeader."Currency Code" = '' then
            BaseAmountLCY := SalesCrMemoLine.Amount
        else
            BaseAmountLCY := Round(SalesCrMemoLine.Amount / SalesCrMemoHeader."Currency Factor", GLSetup."Amount Rounding Precision");

        BaseAmountLCY := -BaseAmountLCY;
        CommissionEntry.Init();
        CommissionEntry."Posting Date" := SalesCrMemoHeader."Posting Date";
        CommissionEntry."Document Type" := CommissionEntry."Document Type"::Abono;
        CommissionEntry."Document No." := SalesCrMemoHeader."No.";
        CommissionEntry."Document Line No." := SalesCrMemoLine."Line No.";
        CommissionEntry."Salesperson Code" := SalesCrMemoHeader."Salesperson Code";
        CommissionEntry."Customer No." := SalesCrMemoHeader."Sell-to Customer No.";
        CommissionEntry."Item No." := SalesCrMemoLine."No.";
        CommissionEntry."Base Amount (LCY)" := BaseAmountLCY;
        CommissionEntry."Commission %" := Pct;
        CommissionEntry."Commission Amount (LCY)" := Round(BaseAmountLCY * Pct / 100, GLSetup."Amount Rounding Precision");
        CommissionEntry."User ID" := CopyStr(UserId(), 1, 50);

        CommissionEntry.Insert();
    end;


    procedure GetCommissionPct(SalespersonCode: Code[20]; ItemCategoryCode: Code[20]; PostingDate: Date): Decimal
    var
        CommissionRate: Record "Commission Rate_LDR";
        SalesPerson: Record "Salesperson/Purchaser";
    begin
        // 1º tarifa del vendedor para esa categoría, la más reciente que ya haya empezado
        CommissionRate.SetRange("Salesperson Code", SalespersonCode);
        CommissionRate.SetRange("Item Category Code", ItemCategoryCode);
        CommissionRate.SetRange("Starting Date", 0D, PostingDate);
        if CommissionRate.FindLast() then
            exit(CommissionRate."Commission %");

        // 2º tarifa general del vendedor (categoría en blanco)
        CommissionRate.SetRange("Item Category Code", '');
        if CommissionRate.FindLast() then
            exit(CommissionRate."Commission %");

        // 3º el % de la ficha del vendedor
        if SalesPerson.Get(SalespersonCode) then
            exit(SalesPerson."Commission %");
        exit(0);
    end;
}
