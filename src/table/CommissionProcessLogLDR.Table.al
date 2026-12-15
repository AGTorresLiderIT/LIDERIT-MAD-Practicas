table 52003 "Commission Process Log_LDR"
{
    Caption = 'Commission Process Log', Comment = 'ESP="Registro del proceso de comisiones"';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.', Comment = 'ESP="Nº mov."';
            AutoIncrement = true;
        }
        field(2; "Run ID"; Guid)
        {
            Caption = 'Run ID', Comment = 'ESP="Id. ejecución"';
        }
        field(3; "Start Date-Time"; DateTime)
        {
            Caption = 'Start Date-Time', Comment = 'ESP="Fecha-hora inicio"';
        }
        field(4; "End Date-Time"; DateTime)
        {
            Caption = 'End Date-Time', Comment = 'ESP="Fecha-hora fin"';
        }
        field(5; "Salesperson Code"; Code[20])
        {
            Caption = 'Salesperson Code', Comment = 'ESP="Cód. vendedor"';
        }
        field(6; Status; Enum Status_LDR)
        {
            Caption = 'Status', Comment = 'ESP="Estado"';
        }
        field(7; "Settlement No."; Code[20])
        {
            Caption = 'Settlement No.', Comment = 'ESP="Nº liquidación"';
        }
        field(8; "Message"; Text[250])
        {
            Caption = 'Message', Comment = 'ESP="Mensaje"';
        }
        field(9; "User ID"; Code[50])
        {
            Caption = 'User ID', Comment = 'ESP="Id. usuario"';
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}
