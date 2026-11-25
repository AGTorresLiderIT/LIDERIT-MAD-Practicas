namespace LIDERITMADPracticas.LIDERITMADPracticas;
using Microsoft.Foundation.Navigate;
using System.Threading;

page 52002 "ListCommissionSettlement_LDR"
{
    ApplicationArea = All;
    Caption = 'Commission Settlement List';
    PageType = List;
    SourceTable = "Commission Settlement_LDR";
    UsageCategory = Lists;
    Editable = false;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                }
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ToolTip = 'Specifies the value of the Salesperson Code field.', Comment = '%';
                }
                field("Settlement Date"; Rec."Settlement Date")
                {
                    ToolTip = 'Specifies the value of the Settlement Date field.', Comment = '%';
                }
                field("Up To Date"; Rec."Up To Date")
                {
                    ToolTip = 'Specifies the value of the Up To Date field.', Comment = '%';
                }
                field("Total Amount (LCY)"; Rec."Total Amount (LCY)")
                {
                    ToolTip = 'Specifies the value of the Total Amount (LCY) field.', Comment = '%';
                }
                field("No. of Entries"; Rec."No. of Entries")
                {
                    ToolTip = 'Specifies the value of the No. of Entries field.', Comment = '%';
                }
                field("Purchase Invoice No."; Rec."Purchase Invoice No.")
                {
                    ToolTip = 'Specifies the value of the Purchase Invoice No. field.', Comment = '%';
                }
                field("No. Series"; Rec."No. Series")
                {
                    ToolTip = 'Specifies the value of the No. Series field.', Comment = '%';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {

            action(Movimientos)
            {
                Caption = 'Movimientos';

                trigger OnAction()
                var
                    CommissionEntry: Record "Commission Entry_LDR";
                begin
                    CommissionEntry.SetRange("Liquidation No.", Rec."No.");
                    Page.Run(Page::"Commission Entries_LDR", CommissionEntry);
                end;
            }
            action(Imprimir)
            {
                Caption = 'Imprimir';
                ApplicationArea = All;
                Image = Print;

                trigger OnAction()
                var
                    Settlement: Record "Commission Settlement_LDR";
                begin
                    Settlement.SetRange("No.", Rec."No.");
                    Report.Run(Report::"Commission Settlement_LDR", true, false, Settlement);
                end;
            }
            action(Deshacer)
            {
                Caption = 'Deshacer liquidación';

                trigger OnAction()
                var
                    SettleMgt: Codeunit "SettleCommissions_LDR";
                begin
                    SettleMgt.DeshacerLiquidacion(Rec);
                    CurrPage.Update(false);
                end;
            }
            action(Settle)
            {
                Caption = 'Liquidar comisiones';
                RunObject = report "Settle Commissions_LDR";
            }

            action(ProgramarLiquidacion)
            {
                Caption = 'Programar liquidación automática';
                ApplicationArea = All;

                trigger OnAction()
                var
                    JobQueueEntry: Record "Job Queue Entry";
                begin
                    JobQueueEntry.SetRange("Object Type to Run", JobQueueEntry."Object Type to Run"::Codeunit);
                    JobQueueEntry.SetRange("Object ID to Run", Codeunit::"Commission Settlement JQ_LDR");
                    if not JobQueueEntry.IsEmpty() then begin
                        Message('La liquidación automática ya está programada.');
                        exit;
                    end;
                    JobQueueEntry.Reset();
                    JobQueueEntry.Init();
                    JobQueueEntry."Object Type to Run" := JobQueueEntry."Object Type to Run"::Codeunit;
                    JobQueueEntry.Validate("Object ID to Run", Codeunit::"Commission Settlement JQ_LDR");
                    JobQueueEntry."Recurring Job" := true;
                    Evaluate(JobQueueEntry."Next Run Date Formula", '<CM+1D>');
                    JobQueueEntry."Starting Time" := 020000T;
                    JobQueueEntry."Earliest Start Date/Time" := CreateDateTime(CalcDate('<CM+1D>', Today()), 020000T);
                    JobQueueEntry."Parameter String" := 'FACTURA=SI;DIAS=0';
                    JobQueueEntry.Insert(true);




                    Codeunit.Run(Codeunit::"Job Queue - Enqueue", JobQueueEntry);

                    Message('Liquidación automática programada.');
                end;
            }
        }
    }
}

