pageextension 52001 "CardSalesperson/Purchaser_LDR" extends "Salesperson/Purchaser Card"
{
    layout
    {
        addafter("Commission %")
        {
            field("Comision pendiente (DL)_LDR"; Rec."Comision pendiente (DL)_LDR")
            {
                ToolTip = 'Specifies the commission not settled yet. Click it to see the entries.', Comment = 'ESP="Especifica la comisión aún sin liquidar. Pulse para ver los movimientos."';
                ApplicationArea = All;

                trigger OnDrillDown()
                var
                    Commission: Record "Commission Entry_LDR";
                begin
                    Commission.SetRange("Salesperson Code", Rec.Code);
                    Commission.SetRange(Liquidated, false);
                    Page.Run(Page::"Commission Entries_LDR", Commission);
                end;
            }
            field("N Proveedor_LDR"; Rec."N Proveedor_LDR")
            {
                ToolTip = 'Specifies the vendor to which the purchase invoice of the commissions is made.', Comment = 'ESP="Especifica el proveedor al que se hace la factura de compra de las comisiones."';
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addafter(Action33)
        {
            action(AbrirCommissionRates_LDR)
            {
                ApplicationArea = All;
                Caption = 'Commission Rates', Comment = 'ESP="Tarifas de comisión"';
                ToolTip = 'Shows the commission rates of the salesperson.', Comment = 'ESP="Muestra las tarifas de comisión del vendedor."';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = SalesLineDisc;

                trigger OnAction()
                var
                    CommissionRate: Record "Commission Rate_LDR";
                begin
                    CommissionRate.SetRange("Salesperson Code", Rec.Code);
                    Page.Run(Page::"List Commission Rate_LDR", CommissionRate);
                end;
            }
        }
    }
}
