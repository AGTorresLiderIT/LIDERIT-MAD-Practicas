xmlport 52000 "Direcc envio obra_LDR"
{
    // FieldDelimiter = '<None>';
    // FieldSeparator = '<TAB>';
    Format = Xml;
    // FieldDelimiter = ';';
    // TextEncoding = UTF8;
    Permissions = tabledata "Ship-to Address" = rimd;
    Direction = both;


    schema
    {
        textelement(Raiz)
        {

            tableelement(Cust; "Customer")
            {
                AutoUpdate = true;
                RequestFilterFields = "No.";
                //SourceTableView = where("Location Code" = filter('<>BLANCO'));


                XmlName = 'RiesgoAutorizadoCYC';



                // textelement(Cliente)
                // {
                //     textattribute(Codigo) { }
                //     textattribute(Name) { }
                // }

                // trigger OnAfterGetRecord()
                // begin
                //     Cliente := ShipToAddr."Customer No.";
                //     Codigo := ShipToAddr.Code;
                //     Name := ShipToAddr.Name;

                // end;


                fieldelement(Cliente; Cust."No.")
                {
                }

                tableelement(ShipToAddr; "Ship-to Address")
                {
                    LinkTable = Cust;
                    LinkFields = "Customer No." = field("No.");
                    XmlName = 'Direccion';

                    fieldelement(Codigo; ShipToAddr.Code)
                    {
                        trigger OnBeforePassField()
                        var
                        begin
                            if ShipToAddr.IsEmpty then
                                currXMLport.Skip();
                        end;
                    }
                    fieldelement(Name; ShipToAddr.Name)
                    {
                        trigger OnBeforePassField()
                        var
                        begin
                            if ShipToAddr.IsEmpty then
                                currXMLport.Skip();
                        end;

                    }

                    trigger OnPreXmlItem()
                    begin
                        //ShipToAddr.SetRange("Customer No.", Cust."No.");
                        if CodAlmacen <> '' then
                            //ShipToAddr.SetRange("Location Code", CodAlmacen);
                            ShipToAddr.SetFilter("Location Code", '<>%1', CodAlmacen);
                    end;


                    trigger OnAfterGetRecord()
                    begin
                        //ShipToAddr.SetRange("Customer No.", Cust."No.");
                        if CodAlmacen <> '' then
                            Message('Entra OnAfterGetRecord');
                        //ShipToAddr.SetRange("Location Code", CodAlmacen);
                    end;
                }

            }

        }
    }


    requestpage
    {
        layout
        {
            area(content)
            {
                group(Filtrar)
                {
                    field("Codigo Almacen"; CodAlmacen)
                    {
                        ApplicationArea = All;
                        TableRelation = Location.Code;
                    }
                }
            }
        }
    }

    var
        CodAlmacen: Code[100];
    // ExcelBuffer : Record "Excel Buffer";
}

