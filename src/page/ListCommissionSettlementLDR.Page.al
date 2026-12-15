namespace LIDERITMADPracticas.LIDERITMADPracticas;
using Microsoft.Foundation.Navigate;
using System.Threading;

page 52002 "ListCommissionSettlement_LDR"
{
    ApplicationArea = All;
    Caption = 'Commission Settlements', Comment = 'ESP="Liquidaciones de comisiones"';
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
                    ToolTip = 'Specifies the number of the settlement.', Comment = 'ESP="Especifica el número de la liquidación."';
                }
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ToolTip = 'Specifies the salesperson settled.', Comment = 'ESP="Especifica el vendedor liquidado."';
                }
                field("Settlement Date"; Rec."Settlement Date")
                {
                    ToolTip = 'Specifies the date of the settlement.', Comment = 'ESP="Especifica la fecha de la liquidación."';
                }
                field("Up To Date"; Rec."Up To Date")
                {
                    ToolTip = 'Specifies the last posting date of the entries included.', Comment = 'ESP="Especifica la última fecha de registro de los movimientos incluidos."';
                }
                field("Total Amount (LCY)"; Rec."Total Amount (LCY)")
                {
                    ToolTip = 'Specifies the sum of the commissions of the settlement.', Comment = 'ESP="Especifica la suma de las comisiones de la liquidación."';
                }
                field("No. of Entries"; Rec."No. of Entries")
                {
                    ToolTip = 'Specifies how many commission entries the settlement includes.', Comment = 'ESP="Especifica cuántos movimientos de comisión incluye la liquidación."';
                }
                field("Purchase Invoice No."; Rec."Purchase Invoice No.")
                {
                    ToolTip = 'Specifies the purchase invoice created for the vendor of the salesperson.', Comment = 'ESP="Especifica la factura de compra creada al proveedor del vendedor."';
                }
                field("No. Series"; Rec."No. Series")
                {
                    ToolTip = 'Specifies the number series used.', Comment = 'ESP="Especifica la serie de números usada."';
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
                Caption = 'Entries', Comment = 'ESP="Movimientos"';
                ToolTip = 'Shows the commission entries of the settlement.', Comment = 'ESP="Muestra los movimientos de comisión de la liquidación."';
                ApplicationArea = All;
                Image = Entries;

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
                Caption = 'Print', Comment = 'ESP="Imprimir"';
                ToolTip = 'Prints the settlement.', Comment = 'ESP="Imprime la liquidación."';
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
                Caption = 'Undo Settlement', Comment = 'ESP="Deshacer liquidación"';
                ToolTip = 'Undoes the settlement: the entries are pending again and the purchase invoice is deleted if it is not posted.', Comment = 'ESP="Deshace la liquidación: los movimientos vuelven a quedar pendientes y se borra la factura de compra si no está registrada."';
                ApplicationArea = All;
                Image = Undo;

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
                Caption = 'Settle Commissions', Comment = 'ESP="Liquidar comisiones"';
                ToolTip = 'Settles the pending commissions up to a date.', Comment = 'ESP="Liquida las comisiones pendientes hasta una fecha."';
                ApplicationArea = All;
                Image = CalculateLines;
                RunObject = report "Settle Commissions_LDR";
            }

            action(ProgramarLiquidacion)
            {
                Caption = 'Schedule Automatic Settlement', Comment = 'ESP="Programar liquidación automática"';
                ToolTip = 'Creates the job queue entry that settles the commissions on the first day of every month.', Comment = 'ESP="Crea la entrada de la cola de proyectos que liquida las comisiones el día 1 de cada mes."';
                ApplicationArea = All;
                Image = Timesheet;

                trigger OnAction()
                var
                    JobQueueEntry: Record "Job Queue Entry";
                begin
                    JobQueueEntry.SetRange("Object Type to Run", JobQueueEntry."Object Type to Run"::Codeunit);
                    JobQueueEntry.SetRange("Object ID to Run", Codeunit::"Commission Settlement JQ_LDR");
                    if not JobQueueEntry.IsEmpty() then begin
                        Message(AlreadyScheduledMsg);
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

                    Message(ScheduledMsg);
                end;
            }
        }
    }

    var
        AlreadyScheduledMsg: Label 'The automatic settlement is already scheduled.', Comment = 'ESP="La liquidación automática ya está programada."';
        ScheduledMsg: Label 'The automatic settlement has been scheduled.', Comment = 'ESP="Liquidación automática programada."';
}
