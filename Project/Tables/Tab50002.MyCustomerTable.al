table 50002 "My Customer Table"
{
    Caption = 'My Customer Table', Comment = 'pl-PL=Moja tabela nabywców';
    DataClassification = CustomerContent;
    LookupPageId = "My Customer List";
    DataCaptionFields = "No.", Name;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.', Comment = 'pl-PL=Nr';
        }
        field(2; Name; Text[50])
        {
            Caption = 'Name', Comment = 'pl-PL=Nazwa';
        }
        field(3; Address; Text[50])
        {
            Caption = 'Address', Comment = 'pl-PL=Adres';
        }
        field(4; City; Text[30])
        {
            Caption = 'City', Comment = 'pl-PL=Miasto';
        }
        field(5; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code', Comment = 'pl-PL=Kod waluty';
            TableRelation = Currency;
        }
        field(6; "Phone No."; Text[30])
        {
            Caption = 'Phone No.', Comment = 'pl-PL=Nr telefonu';
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
}
