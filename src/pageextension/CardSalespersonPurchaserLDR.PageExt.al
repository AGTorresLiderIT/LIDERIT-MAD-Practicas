pageextension 52001 "CardSalesperson/Purchaser_LDR" extends "Salesperson/Purchaser Card"
{
    layout
    {
        addafter("Commission %")
        {
            field("Comision pendiente (DL)_LDR"; Rec."Comision pendiente (DL)_LDR")
            {
                ToolTip = 'Specifies the value of the Commission % field.', Comment = '%';
                ApplicationArea = all;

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
                Caption = 'Página tarifas', comment = 'NLB="YourLanguageCaption"';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = Image;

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
