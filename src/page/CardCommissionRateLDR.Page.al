namespace LIDERITMADPracticas.LIDERITMADPracticas;

page 52004 "Card Commission Rate_LDR"
{
    ApplicationArea = All;
    Caption = 'Commission Rate Card', Comment = 'ESP="Ficha tarifa de comisión"';
    PageType = Card;
    SourceTable = "Commission Rate_LDR";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General', Comment = 'ESP="General"';

                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ToolTip = 'Specifies the salesperson of the rate.', Comment = 'ESP="Especifica el vendedor de la tarifa."';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the item category of the rate. Leave it blank for the general rate of the salesperson.', Comment = 'ESP="Especifica la categoría de producto de la tarifa. Déjela en blanco para la tarifa general del vendedor."';
                }
                field("Commission %"; Rec."Commission %")
                {
                    ToolTip = 'Specifies the commission percentage.', Comment = 'ESP="Especifica el porcentaje de comisión."';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the date from which the rate applies.', Comment = 'ESP="Especifica la fecha desde la que se aplica la tarifa."';
                }
            }
        }
    }
}
