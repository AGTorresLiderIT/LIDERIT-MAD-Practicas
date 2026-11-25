page 52006 "Import Errors_LDR"
{
    PageType = List;
    SourceTable = ImportError_LDR;
    SourceTableTemporary = true;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Row No."; Rec."Row No.") { ApplicationArea = All; }
                field(Motivo; Rec.Reason) { ApplicationArea = All; }
            }
        }
    }
}