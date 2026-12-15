namespace LIDERITMADPracticas.LIDERITMADPracticas;

using Microsoft.Sales.Setup;
using Microsoft.Foundation.NoSeries;
using Microsoft.Finance.GeneralLedger.Account;

tableextension 52002 "Sales&ReceivablesSetup_LDR" extends "Sales & Receivables Setup"
{
    fields
    {
        field(52000; "N serie liquidacion comisiones_LDR"; Code[20])
        {
            Caption = 'Commission Settlement Nos.', Comment = 'ESP="Nº serie liquidaciones comisiones"';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(52001; "Cuenta comisiones_LDR"; Code[20])
        {
            Caption = 'Commission Account', Comment = 'ESP="Cuenta comisiones"';
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account";
        }
    }
}
