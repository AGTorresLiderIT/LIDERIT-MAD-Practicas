
pageextension 52003 "Ship-to Address List_LDR" extends "Ship-to Address List"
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