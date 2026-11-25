namespace LIDERITMADPracticas.LIDERITMADPracticas;
using Microsoft.Foundation.Navigate;
using System.Utilities;

page 52000 "Commission Entries_LDR"
{
    ApplicationArea = All;
    Caption = 'Commission Entries';
    PageType = List;
    SourceTable = "Commission Entry_LDR";
    UsageCategory = Lists;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;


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
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the value of the Posting Date field.', Comment = '%';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the value of the Document Type field.', Comment = '%';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the value of the Document No. field.', Comment = '%';
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                    ToolTip = 'Specifies the value of the Document Line No. field.', Comment = '%';
                }
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ToolTip = 'Specifies the value of the Salesperson Code field.', Comment = '%';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ToolTip = 'Specifies the value of the Customer No. field.', Comment = '%';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.', Comment = '%';
                }
                field("Base Amount (LCY)"; Rec."Base Amount (LCY)")
                {
                    ToolTip = 'Specifies the value of the Base Amount (LCY) field.', Comment = '%';
                }
                field("Commission %"; Rec."Commission %")
                {
                    ToolTip = 'Specifies the value of the Commission % field.', Comment = '%';
                }
                field("Commission Amount (LCY)"; Rec."Commission Amount (LCY)")
                {
                    ToolTip = 'Specifies the value of the Commission Amount (LCY) field.', Comment = '%';
                }
                field(Liquidated; Rec.Liquidated)
                {
                    ToolTip = 'Specifies the value of the Liquidated field.', Comment = '%';
                }
                field("Liquidation No."; Rec."Liquidation No.")
                {
                    ToolTip = 'Specifies the value of the Liquidation No. field.', Comment = '%';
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
        area(Navigation)
        {
            action(Navegar)
            {
                ApplicationArea = All;
                Caption = 'Navegar';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;


                trigger OnAction()
                var
                    Navigate: Page Navigate;
                begin
                    Navigate.SetDoc(Rec."Posting Date", Rec."Document No.");
                    Navigate.Run();
                end;
            }

            action(ExportarFichero)
            {
                ApplicationArea = All;
                Caption = 'Exportar fichero nóminas';

                trigger OnAction()
                var
                    Comisiones: Record "Commission Entry_LDR";
                    TempBlob: Codeunit "Temp Blob";
                    MiXMLport: XmlPort "Commission Payroll Export_LDR";
                    OutStr: OutStream;
                    InStr: InStream;
                    FileName: Text;
                begin
                    CurrPage.SetSelectionFilter(Comisiones);
                    MiXMLport.SetTableView(Comisiones);

                    TempBlob.CreateOutStream(OutStr);
                    MiXMLport.SetDestination(OutStr);
                    MiXMLport.Export();

                    FileName := 'COMISIONES_' + Format(Today, 0, '<Year4><Month,2>') + '.csv';
                    TempBlob.CreateInStream(InStr);
                    DownloadFromStream(InStr, '', '', '', FileName);
                end;
            }


            action(ExportarExcel_LDR)
            {
                ApplicationArea = All;
                Caption = 'Exportar a Excel';

                trigger OnAction()
                var
                    Exportar: Codeunit "Exportar Comisiones_LDR";
                begin
                    Exportar.ExportarComisiones(Rec);
                end;
            }
        }
    }
}