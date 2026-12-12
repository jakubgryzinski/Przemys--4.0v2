table 50000 Vehicle
{
    Caption = 'Vehicle', Comment = 'pl-PL=Pojazd';
    DataClassification = CustomerContent;

    fields
    {
        field(10; Model; Code[20])
        {
            Caption = 'Model', Comment = 'pl-PL=Model';
        }
        field(20; VIN; Code[20])
        {
            Caption = 'VIN', Comment = 'pl-PL=VIN';
        }
        field(30; Description; Text[50])
        {
            Caption = 'Description', Comment = 'pl-PL=Opis';
        }
        field(40; Transmission; Option)
        {
            Caption = 'Transmission', Comment = 'pl-PL=Rodzaj skrzyni biegów';
            OptionMembers = Automatic,"4-Speed","5-Speed";
            OptionCaption = 'Automatic,4-Speed,5-Speed', Comment = 'pl-PL=Automatyczna,4-biegowa,5-biegowa';
        }
        field(50; "List Price"; Decimal)
        {
            Caption = 'List Price', Comment = 'pl-PL=Cena';
        }
        field(60; "Date of Manufacturing"; Date)
        {
            Caption = 'Date of Manufacturing', Comment = 'pl-PL=Data produkcji';
        }
    }

    keys
    {
        key(PK; Model, VIN)
        {
            Clustered = true;
        }
    }
}
