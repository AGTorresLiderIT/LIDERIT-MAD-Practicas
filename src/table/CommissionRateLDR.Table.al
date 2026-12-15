table 52002 "Commission Rate_LDR"
{
    Caption = 'Commission Rate';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Salesperson Code"; Code[20])
        {
            Caption = 'Salesperson Code';
            TableRelation = "Salesperson/Purchaser".Code;
        }
        field(2; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code';
            TableRelation = "Item Category".Code;
        }
        field(3; "Commission %"; Decimal)
        {
            Caption = 'Commission %';
            MinValue = 0;
            MaxValue = 100;
        }
        field(4; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
        }

    }
    keys
    {
        key(PK; "Salesperson Code", "Item Category Code", "Starting Date")
        {
            Clustered = true;
        }
    }
}
