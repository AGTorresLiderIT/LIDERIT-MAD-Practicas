pageextension 52000 "ItemCard_LDR" extends "Item Card"
{
    layout
    {
        addafter("No.")
        {
            field("Excluir Comision_LDR"; Rec."Excluir Comision_LDR")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies that sales of this item do not generate commission.', Comment = 'ESP="Especifica que las ventas de este producto no generan comisión."';
            }
        }
    }
}
