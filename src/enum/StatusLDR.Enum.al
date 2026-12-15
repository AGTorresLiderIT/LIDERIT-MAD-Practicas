namespace LIDERITMADPracticas.LIDERITMADPracticas;

enum 52001 "Status_LDR"
{
    Extensible = true;

    value(0; "Correcto")
    {
        Caption = 'Success', Comment = 'ESP="Correcto"';
    }
    value(1; "Aviso")
    {
        Caption = 'Warning', Comment = 'ESP="Aviso"';
    }
    value(2; Error)
    {
        Caption = 'Error', Comment = 'ESP="Error"';
    }
}
