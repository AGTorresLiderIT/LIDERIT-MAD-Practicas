namespace LIDERITMADPracticas.LIDERITMADPracticas;

enum 52000 "DocumentType_LDR"
{
    Extensible = true;

    value(0; "Factura")
    {
        Caption = 'Invoice', Comment = 'ESP="Factura"';
    }
    value(1; "Abono")
    {
        Caption = 'Credit Memo', Comment = 'ESP="Abono"';
    }
}
