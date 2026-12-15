report 52001 "Commission Settlement_LDR"
{
    Caption = 'Commission Settlement', Comment = 'ESP="Liquidación de comisiones"';
    DefaultLayout = RDLC;
    RDLCLayout = './src/report/layout/CommissionSettlement.rdlc';

    dataset
    {
        dataitem(Settlement; "Commission Settlement_LDR")
        {
            RequestFilterFields = "No.", "Salesperson Code";

            column(CompanyName; CompanyInfo.Name) { }
            column(CompanyPicture; CompanyInfo.Picture) { }
            column(SettlementNo; "No.") { }
            column(SalespersonCode; "Salesperson Code") { }
            column(SalespersonName; SalespersonName) { }
            column(UpToDate; "Up To Date") { }
            column(TotalAmount; "Total Amount (LCY)") { }

            dataitem(Entry; "Commission Entry_LDR")
            {
                DataItemLink = "Liquidation No." = field("No.");

                column(PostingDate; "Posting Date") { }
                column(DocumentType; Format("Document Type")) { }
                column(DocumentNo; "Document No.") { }
                column(CustomerNo; "Customer No.") { }
                column(ItemNo; "Item No.") { }
                column(BaseAmount; "Base Amount (LCY)") { }
                column(CommissionPct; "Commission %") { }
                column(CommissionAmount; "Commission Amount (LCY)") { }
            }

            trigger OnAfterGetRecord()
            var
                Salesperson: Record "Salesperson/Purchaser";
            begin
                Settlement.CalcFields("Total Amount (LCY)");
                if Salesperson.Get("Salesperson Code") then
                    SalespersonName := Salesperson.Name
                else
                    SalespersonName := '';
            end;
        }
    }

    trigger OnInitReport()
    begin
        CompanyInfo.Get();
        CompanyInfo.CalcFields(Picture);
    end;

    var
        CompanyInfo: Record "Company Information";
        SalespersonName: Text;
}