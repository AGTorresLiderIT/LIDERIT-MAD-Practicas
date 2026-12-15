namespace LIDERITMADPracticas.LIDERITMADPracticas;

page 52005 "List Commission Process Log"
{
    ApplicationArea = All;
    Caption = 'Commission Process Log', Comment = 'ESP="Registro del proceso de comisiones"';
    PageType = List;
    SourceTable = "Commission Process Log_LDR";
    UsageCategory = Lists;
    Editable = false;
    SourceTableView = sorting("Entry No.") order(descending);

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the number of the log line.', Comment = 'ESP="Especifica el número de la línea del registro."';
                }
                field("Run ID"; Rec."Run ID")
                {
                    ToolTip = 'Specifies the run of the job queue. All the lines of the same run have the same ID.', Comment = 'ESP="Especifica la ejecución de la cola. Todas las líneas de una misma ejecución tienen el mismo id."';
                }
                field("Start Date-Time"; Rec."Start Date-Time")
                {
                    ToolTip = 'Specifies when the processing of the salesperson started.', Comment = 'ESP="Especifica cuándo empezó el proceso del vendedor."';
                }
                field("End Date-Time"; Rec."End Date-Time")
                {
                    ToolTip = 'Specifies when the processing of the salesperson ended.', Comment = 'ESP="Especifica cuándo terminó el proceso del vendedor."';
                }
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ToolTip = 'Specifies the salesperson processed.', Comment = 'ESP="Especifica el vendedor procesado."';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies whether the settlement was correct, has a warning or failed.', Comment = 'ESP="Especifica si la liquidación fue correcta, tiene un aviso o falló."';
                }
                field("Settlement No."; Rec."Settlement No.")
                {
                    ToolTip = 'Specifies the settlement created.', Comment = 'ESP="Especifica la liquidación creada."';
                }
                field("Message"; Rec.Message)
                {
                    ToolTip = 'Specifies the warning or error text.', Comment = 'ESP="Especifica el texto del aviso o del error."';
                }
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the user who ran the process.', Comment = 'ESP="Especifica el usuario que ejecutó el proceso."';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(AbrirLiquidaciones)
            {
                ApplicationArea = All;
                Caption = 'Open Settlement', Comment = 'ESP="Abrir liquidación"';
                ToolTip = 'Opens the settlement of the selected line.', Comment = 'ESP="Abre la liquidación de la línea seleccionada."';
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    CommissionSettlement: Record "Commission Settlement_LDR";
                    PageCmsnSettlement: Page ListCommissionSettlement_LDR;
                begin
                    CommissionSettlement.SetRange("No.", Rec."Settlement No.");

                    PageCmsnSettlement.SetTableView(CommissionSettlement);
                    PageCmsnSettlement.Run();
                end;
            }
        }
    }
}
