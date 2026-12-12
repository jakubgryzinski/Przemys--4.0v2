table 50003 "My Customer Comment"
{
    Caption = 'My Customer Comment', Comment = 'pl-PL=Komentarz mojego nabywcy';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "My Customer No."; Code[20])
        {
            Caption = 'My Customer No.', Comment = 'pl-PL=Mój nr nabywcy';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.', Comment = 'pl-PL=Nr linii';
        }
        field(3; Comment; Text[250])
        {
            Caption = 'Comment', Comment = 'pl-PL=Komentarz';
        }
    }

    keys
    {
        key(PK; "My Customer No.", "Line No.")
        {
            Clustered = true;
        }
    }
}
