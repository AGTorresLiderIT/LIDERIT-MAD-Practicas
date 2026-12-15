table 52007 "ImportError_LDR"
{
    Caption = 'Import Error', Comment = 'ESP="Error de importación"';

    fields
    {
        field(1; "Row No."; Integer)
        {
            Caption = 'Row No.', Comment = 'ESP="Nº fila"';
        }
        field(2; Reason; Text[250])
        {
            Caption = 'Reason', Comment = 'ESP="Motivo"';
        }
    }

    keys
    {
        key(PK; "Row No.") { Clustered = true; }
    }
}
