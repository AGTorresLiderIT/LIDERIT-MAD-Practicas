namespace LIDERITMADPracticas.LIDERITMADPracticas;
using Microsoft.CRM.Team;
using Microsoft.Inventory.Item;
using System.IO;

page 52003 "List Commission Rate_LDR"
{
    ApplicationArea = All;
    Caption = 'Commission Rates';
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
                    ToolTip = 'Specifies the value of the Salesperson Code field.', Comment = '%';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the value of the Item Category Code field.', Comment = '%';
                }
                field("Commission %"; Rec."Commission %")
                {
                    ToolTip = 'Specifies the value of the Commission % field.', Comment = '%';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the value of the Starting Date field.', Comment = '%';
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
                Caption = 'Importar desde Excel';
                ApplicationArea = All;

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
        UploadExcelMsg: Label 'Porfavor, elija una archivo excel';
        NoFileFoundMsg: Label 'No es encontró ningún archivo excel';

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
                Motivo := 'El vendedor no existe'
            else
                if (CodCategoria <> '') and not Categoria.Get(CodCategoria) then
                    Motivo := 'La categoría no existe'
                else
                    if (CommissionText = '') or not Evaluate(Porcentaje, CommissionText) then
                        Motivo := 'El % no es numérico'
                    else
                        if (Porcentaje < 0) or (Porcentaje > 100) then
                            Motivo := 'El % no está entre 0 y 100'
                        else
                            if (StartingDateText <> '') and not Evaluate(Fecha, StartingDateText) then
                                Motivo := 'La fecha no es válida';

            if Motivo <> '' then begin
                TempErrores.Init();
                TempErrores."Row No." := RowNo;
                TempErrores.Reason := CopyStr(Motivo, 1, 250);
                TempErrores.Insert();
                NumErrores += 1;
            end else
                if Tarifa.Get(CodVendedor, CodCategoria) then begin
                    Tarifa."Commission %" := Porcentaje;
                    Tarifa."Starting Date" := Fecha;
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

        Message('Importadas: %1\Modificadas: %2\Con error: %3', NumImportadas, NumModificadas, NumErrores);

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