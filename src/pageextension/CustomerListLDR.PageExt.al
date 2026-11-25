pageextension 52004 "Customer List_LDR" extends "Customer List"
{
    actions
    {
        addlast(Processing)
        {
            action(ExportarXML_LDR)
            {
                Caption = 'Exportar XML';
                ApplicationArea = All;

                trigger OnAction()
                begin
                    Xmlport.Run(52000, true, false);
                end;
            }

            action(ImportarXML_LDR)
            {
                Caption = 'Importar XML';
                ApplicationArea = All;

                trigger OnAction()
                begin
                    Xmlport.Run(52000, true, true);
                end;
            }
        }
    }
}
