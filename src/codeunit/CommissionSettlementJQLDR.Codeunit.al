namespace LIDERITMADPracticas.LIDERITMADPracticas;
using System.Threading;
using Microsoft.Sales.Setup;
using Microsoft.CRM.Team;

codeunit 52004 "Commission Settlement JQ_LDR"
{
    TableNo = "Job Queue Entry";

    trigger OnRun()
    var

        Parametros: Text;
        Factura: Text;
        DiasTexto: Text;
        Separador: Integer;
        Dias: Integer;
        FechaHasta: Date;
        Vendedor: Record "Salesperson/Purchaser";
        SettleCommissions: Codeunit SettleCommissions_LDR;
        Log: Record "Commission Process Log_LDR";
        SalesSetup: Record "Sales & Receivables Setup"; // NUEVO (punto 5)
        CommissionEntry: Record "Commission Entry_LDR"; // NUEVO (punto 6)
        MensajeAviso: Text;
        RunId: Guid;
        Start: DateTime;
        LiquidacionRealizada: Boolean;
        ImporteTotal: Decimal;
        NumAvisos: Integer;
        NumLiq: Code[20];


    begin
        //Comprobacion parameter string

        Parametros := UpperCase(Rec."Parameter String");

        if Parametros = '' then
            Parametros := 'FACTURA=SI;DIAS=0';

        Separador := StrPos(Parametros, ';');

        if Separador = 0 then begin
            Error(DaysMissingErr);
        end else begin
            Factura := CopyStr(Parametros, 1, Separador - 1);
            DiasTexto := CopyStr(Parametros, Separador + 1);

            if CopyStr(DiasTexto, 1, 5) <> 'DIAS=' then
                Error(WrongFormatErr);

            if not Evaluate(Dias, CopyStr(DiasTexto, 6)) then
                Error(DaysNotNumberErr);

            if Dias < 0 then
                Error(DaysNegativeErr);
        end;

        if (Factura <> 'FACTURA=SI') and (Factura <> 'FACTURA=NO') then
            Error(InvoiceValueErr);


        //Ultimo dia del anterior mes
        FechaHasta := CalcDate('<-CM-1D>', Today()) - Dias;

        SalesSetup.Get();
        if SalesSetup."N serie liquidacion comisiones_LDR" = '' then
            Error(NoSeriesMissingErr);
        if (Factura = 'FACTURA=SI') and (SalesSetup."Cuenta comisiones_LDR" = '') then
            Error(AccountMissingErr);

        MensajeAviso := NoInvoiceWarningMsg;
        RunId := CreateGuid();

        // NUEVO (punto 6): si no hay nada pendiente, se deja constancia y se termina
        CommissionEntry.SetRange(Liquidated, false);
        CommissionEntry.SetFilter("Posting Date", '<=%1', FechaHasta);
        CommissionEntry.SetFilter("Salesperson Code", '<>%1', '');   // ← NUEVA: solo los que tienen vendedor
        if CommissionEntry.IsEmpty() then begin
            Log.Init();
            Log."Run ID" := RunId;
            Log."Start Date-Time" := CurrentDateTime();
            Log."End Date-Time" := CurrentDateTime();
            Log.Status := Log.Status::Aviso;
            Log.Message := NoPendingCommissionsMsg;
            Log."User ID" := CopyStr(UserId(), 1, 50);
            Log.Insert();
            exit;
        end;

        if Vendedor.FindSet() then
            repeat
                ClearLastError();
                Start := CurrentDateTime();
                Clear(Log);
                Log.Init();
                Log."Run ID" := RunId;
                Log."Start Date-Time" := Start;
                Log."Salesperson Code" := Vendedor.Code;
                Log."User ID" := CopyStr(UserId(), 1, 50);

                SettleCommissions.SetParametros(FechaHasta, Factura = 'FACTURA=SI');

                if SettleCommissions.Run(Vendedor) then begin
                    SettleCommissions.GetResultado(LiquidacionRealizada, ImporteTotal, NumAvisos, NumLiq);
                    if LiquidacionRealizada then begin
                        Log."Settlement No." := NumLiq;
                        if NumAvisos > 0 then begin
                            Log.Message := MensajeAviso;
                            Log.Status := Log.Status::Aviso;
                        end else
                            Log.Status := Log.Status::Correcto;
                        Log."End Date-Time" := CurrentDateTime();
                        Log.Insert();
                    end;
                end else begin
                    Log.Message := CopyStr(GetLastErrorText(), 1, 250);
                    Log.Status := Log.Status::Error;
                    Log."End Date-Time" := CurrentDateTime();
                    Log.Insert();
                end;

                Commit();
            until Vendedor.Next() = 0;


    end;

    var
        DaysMissingErr: Label 'The DIAS parameter is missing. Use FACTURA=SI;DIAS=0.', Comment = 'ESP="Falta el parámetro DIAS. Use FACTURA=SI;DIAS=0."';
        WrongFormatErr: Label 'Wrong format. Use FACTURA=SI;DIAS=0.', Comment = 'ESP="Formato incorrecto. Use FACTURA=SI;DIAS=0."';
        DaysNotNumberErr: Label 'DIAS must be a number.', Comment = 'ESP="DIAS debe ser un número."';
        DaysNegativeErr: Label 'DIAS cannot be negative.', Comment = 'ESP="DIAS no puede ser negativo."';
        InvoiceValueErr: Label 'FACTURA must be SI or NO.', Comment = 'ESP="FACTURA debe ser SI o NO."';
        NoSeriesMissingErr: Label 'The commission settlement number series is missing in the sales setup.', Comment = 'ESP="Falta la serie de liquidaciones en la configuración de ventas."';
        AccountMissingErr: Label 'The commission account is missing in the sales setup.', Comment = 'ESP="Falta la cuenta de comisiones en la configuración de ventas."';
        NoInvoiceWarningMsg: Label 'Settled without invoice: the salesperson has no valid vendor or the total is not positive.', Comment = 'ESP="Liquidado sin factura: el vendedor no tiene un proveedor válido o el total no es positivo."';
        NoPendingCommissionsMsg: Label 'No pending commissions.', Comment = 'ESP="Sin comisiones pendientes."';
}
