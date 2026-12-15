namespace LIDERITMADPracticas.LIDERITMADPracticas;
using Microsoft.Foundation.Navigate;
using System.Utilities;

page 52000 "Commission Entries_LDR"
{
    ApplicationArea = All;
    Caption = 'Commission Entries', Comment = 'ESP="Movimientos de comisión"';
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
                    ToolTip = 'Specifies the number of the entry.', Comment = 'ESP="Especifica el número del movimiento."';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the posting date of the sales document.', Comment = 'ESP="Especifica la fecha de registro del documento de venta."';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies whether the entry comes from an invoice or a credit memo.', Comment = 'ESP="Especifica si el movimiento viene de una factura o de un abono."';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the number of the posted sales document.', Comment = 'ESP="Especifica el número del documento de venta registrado."';
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                    ToolTip = 'Specifies the line of the sales document.', Comment = 'ESP="Especifica la línea del documento de venta."';
                }
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ToolTip = 'Specifies the salesperson who earns the commission.', Comment = 'ESP="Especifica el vendedor que cobra la comisión."';
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ToolTip = 'Specifies the customer of the sales document.', Comment = 'ESP="Especifica el cliente del documento de venta."';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the item of the line.', Comment = 'ESP="Especifica el producto de la línea."';
                }
                field("Base Amount (LCY)"; Rec."Base Amount (LCY)")
                {
                    ToolTip = 'Specifies the line amount without VAT in local currency. It is negative for credit memos.', Comment = 'ESP="Especifica el importe de la línea sin IVA en divisa local. Es negativo en los abonos."';
                }
                field("Commission %"; Rec."Commission %")
                {
                    ToolTip = 'Specifies the commission percentage applied.', Comment = 'ESP="Especifica el porcentaje de comisión aplicado."';
                }
                field("Commission Amount (LCY)"; Rec."Commission Amount (LCY)")
                {
                    ToolTip = 'Specifies the commission amount in local currency.', Comment = 'ESP="Especifica el importe de la comisión en divisa local."';
                }
                field(Liquidated; Rec.Liquidated)
                {
                    ToolTip = 'Specifies whether the entry has been settled.', Comment = 'ESP="Especifica si el movimiento está liquidado."';
                }
                field("Liquidation No."; Rec."Liquidation No.")
                {
                    ToolTip = 'Specifies the settlement that includes the entry.', Comment = 'ESP="Especifica la liquidación que incluye el movimiento."';
                }
                field("User ID"; Rec."User ID")
                {
                    ToolTip = 'Specifies the user who posted the document.', Comment = 'ESP="Especifica el usuario que registró el documento."';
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
                Caption = 'Find entries', Comment = 'ESP="Navegar"';
                ToolTip = 'Finds all entries and documents for the document of the selected line.', Comment = 'ESP="Busca todos los movimientos y documentos del documento de la línea seleccionada."';
                Image = Navigate;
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
                Caption = 'Export payroll file', Comment = 'ESP="Exportar fichero nóminas"';
                ToolTip = 'Exports the selected entries to a CSV file for payroll.', Comment = 'ESP="Exporta los movimientos seleccionados a un fichero CSV para nóminas."';
                Image = Export;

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
                Caption = 'Export to Excel', Comment = 'ESP="Exportar a Excel"';
                ToolTip = 'Exports the entries with the filters of the page to Excel.', Comment = 'ESP="Exporta a Excel los movimientos con los filtros de la página."';
                Image = ExportToExcel;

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
