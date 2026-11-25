permissionset 52000 "GeneratedPeion_LDR"
{
    Assignable = true;
    Permissions = tabledata "Commission Entry_LDR" = RIMD,
        table "Commission Entry_LDR" = X,
        codeunit "Commission MGT_LDR" = X,
        tabledata "Commission Settlement_LDR" = RIMD,
        table "Commission Settlement_LDR" = X,
        page "Commission Entries_LDR" = X,
        tabledata "Commission Rate_LDR" = RIMD,
        table "Commission Rate_LDR" = X,
        report "Commission Settlement_LDR" = X,
        report "Settle Commissions_LDR" = X,
        codeunit SettleCommissions_LDR = X,
        page ListCommissionSettlement_LDR = X,
        codeunit "Exportar Comisiones_LDR" = X,
        xmlport "Commission Payroll Export_LDR" = X,
        xmlport "Direcc envio obra_LDR" = X,
        page "Card Commission Rate_LDR" = X,
        page "List Commission Rate_LDR" = X,
        tabledata ImportError_LDR = RIMD,
        table ImportError_LDR = X,
        tabledata "Commission Process Log_LDR" = RIMD,
        table "Commission Process Log_LDR" = X,
        page "Import Errors_LDR" = X;
}