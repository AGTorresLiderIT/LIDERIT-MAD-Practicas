
tableextension 52001 "Salesperson/Purchaser_LDR" extends "Salesperson/Purchaser"
{
    fields
    {
        field(52000; "Comision pendiente (DL)_LDR"; Decimal)
        {
            Caption = 'Comision pendiente (DL)';
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = sum("Commission Entry_LDR"."Commission Amount (LCY)" where(Liquidated = const(false)));
        }
        field(52001; "N Proveedor_LDR"; Code[20])
        {
            Caption = 'N Proveedor';
            TableRelation = Vendor;
        }
    }
}
