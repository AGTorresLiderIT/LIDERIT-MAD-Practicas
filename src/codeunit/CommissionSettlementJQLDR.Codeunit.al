namespace LIDERITMADPracticas.LIDERITMADPracticas;
using System.Threading;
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
        Separador := StrPos(Parametros, ';');

        if Separador = 0 then begin
            Error('Falta el parametro DIAS');
        end else begin
            Factura := CopyStr(Parametros, 1, Separador - 1);
            DiasTexto := CopyStr(Parametros, Separador + 1);

            if CopyStr(DiasTexto, 1, 5) <> 'DIAS=' then
                Error('Formato incorrecto. Usa FACTURA=SI;DIAS=0.');

            if not Evaluate(Dias, CopyStr(DiasTexto, 6)) then
                Error('DIAS debe ser un numero.');

            if Dias < 0 then
                Error('DIAS no puede ser negativo.');
        end;

        if (Factura <> 'FACTURA=SI') and (Factura <> 'FACTURA=NO') then
            Error('FACTURA debe ser SI o NO.');


        //Ultimo dia del anterior mes
        FechaHasta := CalcDate('<-CM-1D>', Today()) - Dias;

        MensajeAviso := 'AVISO: El vendedor no tiene proveedor o no tiene importe total';
        RunId := CreateGuid();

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
}
