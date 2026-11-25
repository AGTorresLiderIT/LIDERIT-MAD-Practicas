namespace LIDERITMADPracticas.LIDERITMADPracticas;

page 52004 "Card Commission Rate_LDR"
{
    ApplicationArea = All;
    Caption = 'Card Commission Rate_LDR';
    PageType = Card;
    SourceTable = "Commission Rate_LDR";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ToolTip = 'Specifies the value of the Salesperson Code field.', Comment = '%';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the value of the Item Category Code field.', Comment = '%';
                }
                field("Commission %"; Rec."Commission %")
                {
                    ToolTip = 'Specifies the value of the Commission % field.', Comment = '%';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the value of the Starting Date field.', Comment = '%';
                }
            }
        }
    }
}
