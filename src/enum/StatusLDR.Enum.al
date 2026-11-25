namespace LIDERITMADPracticas.LIDERITMADPracticas;

enum 52001 "Status_LDR"
{
    Extensible = true;

    value(0; "Correcto")
    {
        Caption = 'Correcto ';
    }
    value(1; "Aviso")
    {
        Caption = 'Aviso ';
    }
    value(2; Error)
    {
        Caption = 'Error';
    }
}
