page 52006 "Import Errors_LDR"
{
    Caption = 'Import Errors', Comment = 'ESP="Errores de importación"';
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
                field("Row No."; Rec."Row No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the row of the Excel file with the error.', Comment = 'ESP="Especifica la fila del Excel con el error."';
                }
                field(Motivo; Rec.Reason)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies why the row was not imported.', Comment = 'ESP="Especifica por qué no se importó la fila."';
                }
            }
        }
    }
}
