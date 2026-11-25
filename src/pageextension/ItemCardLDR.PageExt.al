pageextension 52000 "ItemCard_LDR" extends "Item Card"
{
    layout
    {
        addafter("No.")
        {
            field("Excluir Comision_LDR"; Rec."Excluir Comision_LDR")
            {
                ApplicationArea = All;
            }

        }
    }
}
