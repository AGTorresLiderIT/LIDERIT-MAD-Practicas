tableextension 52001 "Salesperson/Purchaser_LDR" extends "Salesperson/Purchaser"
{
    fields
    {
        field(52000; "Comision pendiente (DL)_LDR"; Decimal)
        {
            Caption = 'Pending Commission (LCY)', Comment = 'ESP="Comisión pendiente (DL)"';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = sum("Commission Entry_LDR"."Commission Amount (LCY)" where("Salesperson Code" = field(Code), Liquidated = const(false)));
        }
        field(52001; "N Proveedor_LDR"; Code[20])
        {
            Caption = 'Vendor No.', Comment = 'ESP="Nº proveedor"';
            TableRelation = Vendor;
        }
    }
}
