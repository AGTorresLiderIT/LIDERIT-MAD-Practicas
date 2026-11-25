table 52003 "Commission Process Log_LDR"
{
    Caption = 'Commission Process Log';
    DataClassification = ToBeClassified;


    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;

        }
        field(2; "Run ID"; Guid)
        {
            Caption = 'Run ID';
        }
        field(3; "Start Date-Time"; DateTime)
        {
            Caption = 'Start Date-Time';
        }
        field(4; "End Date-Time"; DateTime)
        {
            Caption = 'End Date-Time';
        }
        field(5; "Salesperson Code"; Code[20])
        {
            Caption = 'Salesperson Code';
        }
        field(6; Status; Enum Status_LDR)
        {
            Caption = 'Status';
        }
        field(7; "Settlement No."; Code[20])
        {
            Caption = 'Settlement No.';
        }
        field(8; "Message"; Text[250])
        {
            Caption = 'Message';
        }
        field(9; "User ID"; Code[50])
        {
            Caption = 'User ID';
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
