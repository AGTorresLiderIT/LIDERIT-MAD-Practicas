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

        ExcelBuffer.CreateNewBook('Movimientos');


        ExcelBuffer.NewRow();
        ExcelBuffer.AddColumn('Fecha registro', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Tipo documento', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Nº documento', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Vendedor', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Nombre vendedor', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Cliente', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Nombre cliente', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Base', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('%', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Comisión', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Liquidado', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Nº liquidación', false, '', true, false, false, '', ExcelBuffer."Cell Type"::Text);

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

        ExcelBuffer.WriteSheet('Movimientos de comisión', CompanyName(), UserId());
        ExcelBuffer.CloseBook();
        ExcelBuffer.SetFriendlyFilename('Movimientos_Comision');
        ExcelBuffer.OpenExcel();
    end;
}
