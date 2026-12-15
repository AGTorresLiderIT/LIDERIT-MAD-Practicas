report 52000 "Settle Commissions_LDR"
{
    ProcessingOnly = true;
    UsageCategory = Tasks;
    Caption = 'Settle Commissions', Comment = 'ESP="Liquidar comisiones"';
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
                    Caption = 'Options', Comment = 'ESP="Opciones"';
                    field("Fecha hasta"; "Fecha hasta")
                    {
                        Caption = 'Up To Date', Comment = 'ESP="Fecha hasta"';
                        ToolTip = 'Specifies the last posting date of the entries to settle.', Comment = 'ESP="Especifica la última fecha de registro de los movimientos que se liquidan."';
                        ApplicationArea = All;
                        ShowMandatory = true;
                    }
                    field("Crear factura de compra"; "Crear factura de compra")
                    {
                        Caption = 'Create Purchase Invoice', Comment = 'ESP="Crear factura de compra"';
                        ToolTip = 'Specifies whether a purchase invoice is created for the vendor of each salesperson.', Comment = 'ESP="Especifica si se crea una factura de compra al proveedor de cada vendedor."';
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
            Error(UpToDateMissingErr);
        if GuiAllowed then
            Window.Open(ProgressMsg);
    end;

    trigger OnPostReport()
    begin
        if GuiAllowed then begin
            Window.Close();
            Message(ResultMsg, SettlementCount, TotalAmount, Warnings);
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
        UpToDateMissingErr: Label 'Specify the up-to date.', Comment = 'ESP="Debe indicar la fecha hasta."';
        ProgressMsg: Label 'Settling salesperson #1##########', Comment = 'ESP="Liquidando vendedor #1##########" #1 = salesperson code';
        ResultMsg: Label 'Settlements created: %1\Total amount: %2\Warnings: %3', Comment = 'ESP="Liquidaciones creadas: %1\Importe total: %2\Avisos: %3" %1 = number of settlements, %2 = total amount, %3 = number of warnings';
}