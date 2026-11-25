pageextension 52002 "Sales&ReceivablesSetup_LDR" extends "Sales & Receivables Setup"
{
    layout
    {
        addafter("Customer Nos.")
        {
            field("N serie liquidacion comisiones_LDR"; Rec."N serie liquidacion comisiones_LDR")
            {
                ApplicationArea = All;
            }
            field("Cuenta comisiones_LDR"; Rec."Cuenta comisiones_LDR")
            {
                ApplicationArea = All;
            }

        }
    }
}
