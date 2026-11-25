table 52000 "Commission Entry_LDR"
{
    Caption = 'Commission Entry';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(2; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(3; "Document Type"; Enum "DocumentType_LDR")
        {
            Caption = 'Document Type';
        }
        field(4; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(5; "Document Line No."; Integer)
        {

        }
        field(6; "Salesperson Code"; Code[20])
        {
            Caption = 'Salesperson Code';
            TableRelation = "Salesperson/Purchaser".Code;
        }
        field(7; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer."No.";
        }
        field(8; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";
        }
        field(9; "Base Amount (LCY)"; Decimal)
        {
            Caption = 'Base Amount (LCY)';
        }
        field(10; "Commission %"; Decimal)
        {
            Caption = 'Commission %';
        }
        field(11; "Commission Amount (LCY)"; Decimal)
        {
            Caption = 'Commission Amount (LCY)';
        }
        field(12; Liquidated; Boolean)
        {
            Caption = 'Liquidated';
        }
        field(13; "Liquidation No."; Code[20])
        {
            Caption = 'Liquidation No.';
        }
        field(14; "User ID"; Code[50])
        {
            Caption = 'User ID';
            TableRelation = "User Setup"."User ID";
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(SK; "Salesperson Code", Liquidated, "Posting Date")
        {
            SumIndexFields = "Commission Amount (LCY)";
        }
    }
}
