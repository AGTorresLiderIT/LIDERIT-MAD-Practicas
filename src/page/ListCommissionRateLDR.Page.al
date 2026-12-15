namespace LIDERITMADPracticas.LIDERITMADPracticas;
using Microsoft.CRM.Team;
using Microsoft.Inventory.Item;
using System.IO;

page 52003 "List Commission Rate_LDR"
{
    ApplicationArea = All;
    Caption = 'Commission Rates', Comment = 'ESP="Tarifas de comisión"';
    PageType = List;
    SourceTable = "Commission Rate_LDR";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ToolTip = 'Specifies the salesperson of the rate.', Comment = 'ESP="Especifica el vendedor de la tarifa."';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the item category of the rate. Leave it blank for the general rate of the salesperson.', Comment = 'ESP="Especifica la categoría de producto de la tarifa. Déjela en blanco para la tarifa general del vendedor."';
                }
                field("Commission %"; Rec."Commission %")
                {
                    ToolTip = 'Specifies the commission percentage.', Comment = 'ESP="Especifica el porcentaje de comisión."';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the date from which the rate applies.', Comment = 'ESP="Especifica la fecha desde la que se aplica la tarifa."';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("&Import")
            {
                Caption = 'Import from Excel', Comment = 'ESP="Importar desde Excel"';
                ToolTip = 'Imports rates from an Excel file with the columns salesperson, item category, % and starting date.', Comment = 'ESP="Importa tarifas desde un Excel con las columnas vendedor, categoría de producto, % y fecha de inicio."';
                ApplicationArea = All;
                Image = ImportExcel;

                trigger OnAction()
                begin
                    ReadExcelSheet();
                    ImportExcelData();
                    CurrPage.Update(false);
                end;
            }
        }
    }

    var
        SheetName: Text[100];
        TempExcelBuffer: Record "Excel Buffer" temporary;
        UploadExcelMsg: Label 'Choose the Excel file', Comment = 'ESP="Elija el archivo Excel"';
        NoFileFoundMsg: Label 'No Excel file was found.', Comment = 'ESP="No se ha encontrado ningún archivo Excel."';
        SalespersonNotFoundTxt: Label 'The salesperson does not exist.', Comment = 'ESP="El vendedor no existe."';
        CategoryNotFoundTxt: Label 'The item category does not exist.', Comment = 'ESP="La categoría no existe."';
        PctNotNumberTxt: Label 'The % is not a number.', Comment = 'ESP="El % no es numérico."';
        PctOutOfRangeTxt: Label 'The % is not between 0 and 100.', Comment = 'ESP="El % no está entre 0 y 100."';
        DateNotValidTxt: Label 'The date is not valid.', Comment = 'ESP="La fecha no es válida."';
        ImportResultMsg: Label 'Imported: %1\Modified: %2\With errors: %3', Comment = 'ESP="Importadas: %1\Modificadas: %2\Con error: %3" %1 = rows inserted, %2 = rows modified, %3 = rows with errors';

    local procedure ReadExcelSheet()
    var
        IStream: InStream;
        FromFile: Text[100];
    begin
        UploadIntoStream(UploadExcelMsg, '', '', FromFile, IStream);
        if FromFile <> '' then
            SheetName := TempExcelBuffer.SelectSheetsNameStream(IStream)
        else
            Error(NoFileFoundMsg);
        TempExcelBuffer.Reset();
        TempExcelBuffer.DeleteAll();
        TempExcelBuffer.OpenBookStream(IStream, SheetName);
        TempExcelBuffer.ReadSheet();
    end;

    local procedure ImportExcelData()
    var
        Tarifa: Record "Commission Rate_LDR";
        Vendedor: Record "Salesperson/Purchaser";
        Categoria: Record "Item Category";
        TempErrores: Record ImportError_LDR temporary;
        RowNo: Integer;
        MaxRowNo: Integer;
        CodVendedor: Code[20];
        CodCategoria: Code[20];
        CommissionText: Text;
        StartingDateText: Text;
        Porcentaje: Decimal;
        Fecha: Date;
        Motivo: Text;
        NumImportadas: Integer;
        NumModificadas: Integer;
        NumErrores: Integer;
    begin
        TempExcelBuffer.Reset();
        if TempExcelBuffer.FindLast() then
            MaxRowNo := TempExcelBuffer."Row No.";

        for RowNo := 2 to MaxRowNo do begin
            CodVendedor := CopyStr(GetValueAtCell(RowNo, 1), 1, 20);
            CodCategoria := CopyStr(GetValueAtCell(RowNo, 2), 1, 20);
            CommissionText := DelChr(GetValueAtCell(RowNo, 3), '=', '%');
            StartingDateText := GetValueAtCell(RowNo, 4);
            Porcentaje := 0;
            Fecha := 0D;

            Motivo := '';
            if not Vendedor.Get(CodVendedor) then
                Motivo := SalespersonNotFoundTxt
            else
                if (CodCategoria <> '') and not Categoria.Get(CodCategoria) then
                    Motivo := CategoryNotFoundTxt
                else
                    if (CommissionText = '') or not Evaluate(Porcentaje, CommissionText) then
                        Motivo := PctNotNumberTxt
                    else
                        if (Porcentaje < 0) or (Porcentaje > 100) then
                            Motivo := PctOutOfRangeTxt
                        else
                            if (StartingDateText <> '') and not Evaluate(Fecha, StartingDateText) then
                                Motivo := DateNotValidTxt;

            if Motivo <> '' then begin
                TempErrores.Init();
                TempErrores."Row No." := RowNo;
                TempErrores.Reason := CopyStr(Motivo, 1, 250);
                TempErrores.Insert();
                NumErrores += 1;
            end else
                if Tarifa.Get(CodVendedor, CodCategoria, Fecha) then begin
                    Tarifa."Commission %" := Porcentaje;
                    Tarifa.Modify();
                    NumModificadas += 1;
                end else begin
                    Tarifa.Init();
                    Tarifa."Salesperson Code" := CodVendedor;
                    Tarifa."Item Category Code" := CodCategoria;
                    Tarifa."Commission %" := Porcentaje;
                    Tarifa."Starting Date" := Fecha;
                    Tarifa.Insert();
                    NumImportadas += 1;
                end;
        end;

        Message(ImportResultMsg, NumImportadas, NumModificadas, NumErrores);

        if NumErrores > 0 then
            Page.Run(Page::"Import Errors_LDR", TempErrores);
    end;

    local procedure GetValueAtCell(RowNo: Integer; ColNo: Integer): Text
    begin
        TempExcelBuffer.Reset();
        if TempExcelBuffer.Get(RowNo, ColNo) then
            exit(TempExcelBuffer."Cell Value as Text")
        else
            exit('');
    end;
}
