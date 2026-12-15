namespace LIDERITMADPracticas.LIDERITMADPracticas;
using System.IO;
using Microsoft.CRM.Team;
using Microsoft.Sales.Customer;

codeunit 52002 "Exportar Comisiones_LDR"
{
    procedure ExportarComisiones(var CommissionEntry: Record "Commission Entry_LDR")
    var
        ExcelBuffer: Record "Excel Buffer" temporary;
        Vendedor: Record "Salesperson/Purchaser";
        Cliente: Record Customer;
        NombreVendedor: Text;
        NombreCliente: Text;
    begin

        ExcelBuffer.CreateNewBook(SheetNameTxt);


        ExcelBuffer.NewRow();
        ExcelBuffer.AddColumn(PostingDateTxt, false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(DocumentTypeTxt, false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(DocumentNoTxt, false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(SalespersonTxt, false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(SalespersonNameTxt, false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CustomerTxt, false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CustomerNameTxt, false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(BaseTxt, false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(PctTxt, false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CommissionTxt, false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(SettledTxt, false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(SettlementNoTxt, false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);

        if CommissionEntry.FindSet() then
            repeat
                NombreVendedor := '';
                if Vendedor.Get(CommissionEntry."Salesperson Code") then
                    NombreVendedor := Vendedor.Name;

                NombreCliente := '';
                if Cliente.Get(CommissionEntry."Customer No.") then
                    NombreCliente := Cliente.Name;

                ExcelBuffer.NewRow();
                ExcelBuffer.AddColumn(CommissionEntry."Posting Date", false, '', false, false, false, 'dd/mm/yyyy', ExcelBuffer."Cell Type"::Date);
                ExcelBuffer.AddColumn(Format(CommissionEntry."Document Type"), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(CommissionEntry."Document No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(CommissionEntry."Salesperson Code", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(NombreVendedor, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(CommissionEntry."Customer No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(NombreCliente, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(CommissionEntry."Base Amount (LCY)", false, '', false, false, false, '#,##0.00', ExcelBuffer."Cell Type"::Number);
                ExcelBuffer.AddColumn(CommissionEntry."Commission %", false, '', false, false, false, '#,##0.00', ExcelBuffer."Cell Type"::Number);
                ExcelBuffer.AddColumn(CommissionEntry."Commission Amount (LCY)", false, '', false, false, false, '#,##0.00', ExcelBuffer."Cell Type"::Number);
                ExcelBuffer.AddColumn(Format(CommissionEntry.Liquidated), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
                ExcelBuffer.AddColumn(CommissionEntry."Liquidation No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);

            until CommissionEntry.Next() = 0;

        ExcelBuffer.WriteSheet(SheetNameTxt, CompanyName(), UserId());
        ExcelBuffer.CloseBook();
        ExcelBuffer.SetFriendlyFilename(FileNameTxt);
        ExcelBuffer.OpenExcel();
    end;

    var
        PostingDateTxt: Label 'Posting Date', Comment = 'ESP="Fecha registro"';
        DocumentTypeTxt: Label 'Document Type', Comment = 'ESP="Tipo documento"';
        DocumentNoTxt: Label 'Document No.', Comment = 'ESP="Nº documento"';
        SalespersonTxt: Label 'Salesperson', Comment = 'ESP="Vendedor"';
        SalespersonNameTxt: Label 'Salesperson Name', Comment = 'ESP="Nombre vendedor"';
        CustomerTxt: Label 'Customer', Comment = 'ESP="Cliente"';
        CustomerNameTxt: Label 'Customer Name', Comment = 'ESP="Nombre cliente"';
        BaseTxt: Label 'Base', Comment = 'ESP="Base"';
        PctTxt: Label '%', Comment = 'ESP="%"';
        CommissionTxt: Label 'Commission', Comment = 'ESP="Comisión"';
        SettledTxt: Label 'Settled', Comment = 'ESP="Liquidado"';
        SettlementNoTxt: Label 'Settlement No.', Comment = 'ESP="Nº liquidación"';
        SheetNameTxt: Label 'Commission Entries', Comment = 'ESP="Movimientos de comisión"';
        FileNameTxt: Label 'Commission_Entries', Comment = 'ESP="Movimientos_Comision"';
}
