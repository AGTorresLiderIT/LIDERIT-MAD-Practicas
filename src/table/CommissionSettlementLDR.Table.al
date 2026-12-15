table 52001 "Commission Settlement_LDR"
{
    Caption = 'Commission Settlement', Comment = 'ESP="Liquidación de comisiones"';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.', Comment = 'ESP="Nº"';
        }
        field(2; "Salesperson Code"; Code[20])
        {
            Caption = 'Salesperson Code', Comment = 'ESP="Cód. vendedor"';
            TableRelation = "Salesperson/Purchaser".Code;
        }
        field(3; "Settlement Date"; Date)
        {
            Caption = 'Settlement Date', Comment = 'ESP="Fecha liquidación"';
        }
        field(4; "Up To Date"; Date)
        {
            Caption = 'Up To Date', Comment = 'ESP="Fecha hasta"';
        }
        field(5; "Total Amount (LCY)"; Decimal)
        {
            Caption = 'Total Amount (LCY)', Comment = 'ESP="Importe total (DL)"';
            FieldClass = FlowField;
            CalcFormula = sum("Commission Entry_LDR"."Commission Amount (LCY)" where("Liquidation No." = field("No.")));
        }
        field(6; "No. of Entries"; Integer)
        {
            Caption = 'No. of Entries', Comment = 'ESP="Nº movimientos"';
            FieldClass = FlowField;
            CalcFormula = count("Commission Entry_LDR" where("Liquidation No." = field("No.")));
        }
        field(7; "Purchase Invoice No."; Code[20])
        {
            Caption = 'Purchase Invoice No.', Comment = 'ESP="Nº factura compra"';
        }
        field(8; "No. Series"; Code[20])
        {
            Caption = 'No. Series', Comment = 'ESP="Nº serie"';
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
