table 52007 "ImportError_LDR"
{
    Caption = 'Import Error';

    fields
    {
        field(1; "Row No."; Integer) { }
        field(2; Reason; Text[250]) { }
    }

    keys
    {
        key(PK; "Row No.") { Clustered = true; }
    }
}