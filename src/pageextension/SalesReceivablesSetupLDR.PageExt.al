pageextension 52002 "Sales&ReceivablesSetup_LDR" extends "Sales & Receivables Setup"
{
    layout
    {
        addafter("Customer Nos.")
        {
            field("N serie liquidacion comisiones_LDR"; Rec."N serie liquidacion comisiones_LDR")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number series of the commission settlements.', Comment = 'ESP="Especifica la serie de números de las liquidaciones de comisiones."';
            }
            field("Cuenta comisiones_LDR"; Rec."Cuenta comisiones_LDR")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the G/L account used in the purchase invoices of the commissions.', Comment = 'ESP="Especifica la cuenta contable de las facturas de compra de comisiones."';
            }
        }
    }
}
