table 52002 "Commission Rate_LDR"
{
    Caption = 'Commission Rate', Comment = 'ESP="Tarifa de comisión"';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Salesperson Code"; Code[20])
        {
            Caption = 'Salesperson Code', Comment = 'ESP="Cód. vendedor"';
            TableRelation = "Salesperson/Purchaser".Code;
        }
        field(2; "Item Category Code"; Code[20])
        {
            Caption = 'Item Category Code', Comment = 'ESP="Cód. categoría producto"';
            TableRelation = "Item Category".Code;
        }
        field(3; "Commission %"; Decimal)
        {
            Caption = 'Commission %', Comment = 'ESP="% comisión"';
            MinValue = 0;
            MaxValue = 100;
        }
        field(4; "Starting Date"; Date)
        {
            Caption = 'Starting Date', Comment = 'ESP="Fecha inicio"';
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
