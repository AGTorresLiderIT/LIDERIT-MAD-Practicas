namespace LIDERITMADPracticas.LIDERITMADPracticas;

page 52005 "List Commission Process Log"
{
    ApplicationArea = All;
    Caption = 'Commission Process Log';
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
                    ToolTip = 'Specifies the value of the Entry No. field.', Comment = '%';
                }
                field("Run ID"; Rec."Run ID")
                {
                    ToolTip = 'Specifies the value of the Run ID field.', Comment = '%';
                }
                field("Start Date-Time"; Rec."Start Date-Time")
                {
                    ToolTip = 'Specifies the value of the Start Date-Time field.', Comment = '%';
                }
                field("End Date-Time"; Rec."End Date-Time")
                {
                    ToolTip = 'Specifies the value of the End Date-Time field.', Comment = '%';
                }
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ToolTip = 'Specifies the value of the Salesperson Code field.', Comment = '%';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
                field("Settlement No."; Rec."Settlement No.")
                {
                    ToolTip = 'Specifies the value of the Settlement No. field.', Comment = '%';
                }
                field("Message"; Rec.Message)
                {
                    ToolTip = 'Specifies the value of the Message field.', Comment = '%';
                }
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the value of the User ID field.', Comment = '%';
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
                Caption = 'Abrir Liquidaciones', comment = 'NLB="YourLanguageCaption"';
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
