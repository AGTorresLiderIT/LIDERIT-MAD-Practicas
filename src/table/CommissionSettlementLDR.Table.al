table 52001 "Commission Settlement_LDR"
{
    Caption = 'Commission Settlement';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Salesperson Code"; Code[20])
        {
            Caption = 'Salesperson Code';
            TableRelation = "Salesperson/Purchaser".Code;
        }
        field(3; "Settlement Date"; Date)
        {
            Caption = 'Settlement Date';
        }
        field(4; "Up To Date"; Date)
        {
            Caption = 'Up To Date';
        }
        field(5; "Total Amount (LCY)"; Decimal)
        {
            Caption = 'Total Amount (LCY)';
            FieldClass = FlowField;
            CalcFormula = sum("Commission Entry_LDR"."Commission Amount (LCY)" where("Liquidation No." = field("No.")));
        }
        field(6; "No. of Entries"; Integer)
        {
            Caption = 'No. of Entries';
            FieldClass = FlowField;
            CalcFormula = count("Commission Entry_LDR" where("Liquidation No." = field("No.")));
        }
        field(7; "Purchase Invoice No."; Code[20])
        {
            Caption = 'Purchase Invoice No.';
        }
        field(8; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        SalesSetup: Record "Sales & Receivables Setup";
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then begin
            SalesSetup.Get();
            "No. Series" := SalesSetup."N serie liquidacion comisiones_LDR";
            "No." := NoSeries.GetNextNo("No. Series");
        end;
    end;
}
