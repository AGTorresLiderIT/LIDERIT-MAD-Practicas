xmlport 52001 "Commission Payroll Export_LDR"
{
    Direction = Export;
    Format = VariableText;

    FieldSeparator = ';';
    FieldDelimiter = '';
    TextEncoding = UTF8;


    Caption = 'Commission Payroll Export', Comment = 'ESP="Exportación de comisiones para nóminas"';
    schema
    {
        textelement(Root)
        {
            tableelement(Cabecera; Integer)
            {
                SourceTableView = where(Number = const(1));

                textelement(Titulo1) { }
                textelement(Titulo2) { }
                textelement(Titulo3) { }
                textelement(Titulo4) { }
                textelement(Titulo5) { }


            }
            tableelement("CommissionEntry"; "Commission Entry_LDR")
            {
                fieldelement(Codigo; CommissionEntry."Salesperson Code") { }
                textelement(Nombre) { }
                textelement(Fecha) { }
                fieldelement(Documento; CommissionEntry."Document No.") { }
                textelement(Importe) { }

                trigger OnAfterGetRecord()
                begin
                    Nombre := '';
                    if Vendedor.Get(CommissionEntry."Salesperson Code") then
                        Nombre := Vendedor.Name;

                    Fecha := Format(CommissionEntry."Posting Date", 0, '<Year4><Month,2><Day,2>');
                    Importe := Format(CommissionEntry."Commission Amount (LCY)", 0, '<Precision,2:2><Standard Format,9>');
                end;

            }
        }
    }

    trigger OnInitXmlPort()
    begin
        Titulo1 := Entrada.FieldCaption("Salesperson Code");
        Titulo2 := Vendedor.FieldCaption(Name);
        Titulo3 := Entrada.FieldCaption("Posting Date");
        Titulo4 := Entrada.FieldCaption("Document No.");
        Titulo5 := Entrada.FieldCaption("Commission Amount (LCY)");
    end;

    var
        Vendedor: Record "Salesperson/Purchaser";
        Entrada: Record "Commission Entry_LDR";
}