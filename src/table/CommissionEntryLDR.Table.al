table 52000 "Commission Entry_LDR"
{
    Caption = 'Commission Entry', Comment = 'ESP="Movimiento de comisión"';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.', Comment = 'ESP="Nº mov."';
            AutoIncrement = true;
        }
        field(2; "Posting Date"; Date)
        {
            Caption = 'Posting Date', Comment = 'ESP="Fecha registro"';
        }
        field(3; "Document Type"; Enum "DocumentType_LDR")
        {
            Caption = 'Document Type', Comment = 'ESP="Tipo documento"';
        }
        field(4; "Document No."; Code[20])
        {
            Caption = 'Document No.', Comment = 'ESP="Nº documento"';
        }
        field(5; "Document Line No."; Integer)
        {
            Caption = 'Document Line No.', Comment = 'ESP="Nº línea documento"';
        }
        field(6; "Salesperson Code"; Code[20])
        {
            Caption = 'Salesperson Code', Comment = 'ESP="Cód. vendedor"';
            TableRelation = "Salesperson/Purchaser".Code;
        }
        field(7; "Customer No."; Code[20])
        {
            Caption = 'Customer No.', Comment = 'ESP="Nº cliente"';
            TableRelation = Customer."No.";
        }
        field(8; "Item No."; Code[20])
        {
            Caption = 'Item No.', Comment = 'ESP="Nº producto"';
            TableRelation = Item."No.";
        }
        field(9; "Base Amount (LCY)"; Decimal)
        {
            Caption = 'Base Amount (LCY)', Comment = 'ESP="Importe base (DL)"';
        }
        field(10; "Commission %"; Decimal)
        {
            Caption = 'Commission %', Comment = 'ESP="% comisión"';
        }
        field(11; "Commission Amount (LCY)"; Decimal)
        {
            Caption = 'Commission Amount (LCY)', Comment = 'ESP="Importe comisión (DL)"';
        }
        field(12; Liquidated; Boolean)
        {
            Caption = 'Settled', Comment = 'ESP="Liquidado"';
        }
        field(13; "Liquidation No."; Code[20])
        {
            Caption = 'Settlement No.', Comment = 'ESP="Nº liquidación"';
        }
        field(14; "User ID"; Code[50])
        {
            Caption = 'User ID', Comment = 'ESP="Id. usuario"';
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
