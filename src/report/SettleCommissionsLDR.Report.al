report 52000 "Settle Commissions_LDR"
{
    ProcessingOnly = true;
    UsageCategory = Tasks;
    Caption = 'Settle Commissions';
    ApplicationArea = All;

    dataset
    {
        dataitem("Salesperson/Purchaser"; "Salesperson/Purchaser")
        {
            RequestFilterFields = Code;

            trigger OnAfterGetRecord()
            var
                LiquidacionRealizada: Boolean;
                ImporteVendedor: Decimal;
                AvisosVendedor: Integer;
                NumLiq: Code[20];
            begin
                if GuiAllowed then
                    Window.Update(1, "Salesperson/Purchaser".Code);

                SettlementMgt.SetParametros("Fecha hasta", "Crear factura de compra");
                SettlementMgt.Run("Salesperson/Purchaser");
                SettlementMgt.GetResultado(LiquidacionRealizada, ImporteVendedor, AvisosVendedor, NumLiq);

                if not LiquidacionRealizada then
                    CurrReport.Skip();

                SettlementCount += 1;
                TotalAmount += ImporteVendedor;
                Warnings += AvisosVendedor;
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Opciones';
                    field("Fecha hasta"; "Fecha hasta")
                    {
                        Caption = 'Fecha hasta';
                        ApplicationArea = All;
                        ShowMandatory = true;
                    }
                    field("Crear factura de compra"; "Crear factura de compra")
                    {
                        Caption = 'Crear factura de compra';
                        ApplicationArea = All;
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            if "Fecha hasta" = 0D then
                "Fecha hasta" := CalcDate('<-CM-1D>', WorkDate());
        end;
    }

    trigger OnPreReport()
    begin
        if "Fecha hasta" = 0D then
            Error('Debe indicar la fecha hasta.');
        if GuiAllowed then
            Window.Open('Liquidando vendedor #1##########');
    end;

    trigger OnPostReport()
    begin
        if GuiAllowed then begin
            Window.Close();
            Message('Liquidaciones creadas: %1\Importe total: %2\Avisos: %3', SettlementCount, TotalAmount, Warnings);
        end;
    end;

    procedure SetParameters(NewFechaHasta: Date; NewCrearFactura: Boolean)
    begin
        "Fecha hasta" := NewFechaHasta;
        "Crear factura de compra" := NewCrearFactura;
    end;

    procedure GetResults(var NewCount: Integer; var NewAmount: Decimal; var NewWarnings: Integer)
    begin
        NewCount := SettlementCount;
        NewAmount := TotalAmount;
        NewWarnings := Warnings;
    end;

    var
        "Fecha hasta": Date;
        "Crear factura de compra": Boolean;
        SettlementMgt: Codeunit "SettleCommissions_LDR";
        Window: Dialog;
        SettlementCount: Integer;
        TotalAmount: Decimal;
        Warnings: Integer;
}