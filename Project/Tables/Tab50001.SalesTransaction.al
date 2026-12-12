table 50001 "Sales Transaction"
{
    Caption = 'Sales Transaction', Comment = 'pl-PL=Transakcja sprzedaży';
    DataClassification = CustomerContent;

    fields
    {
        field(10; "Line No."; Integer)
        {
            Caption = 'Line No.', Comment = 'pl-PL=Nr wiersza';
        }
        field(20; "Salesperson Code"; Code[10])
        {
            Caption = 'Salesperson Code', Comment = 'pl-PL=Kod sprzedawcy';
            TableRelation = "Salesperson/Purchaser" where("Commission %" = filter(> 0));
        }
        field(30; Type; Option)
        {
            Caption = 'Type', Comment = 'pl-PL=Typ';
            OptionMembers = "G/L Account",Item,Resource;
            OptionCaption = 'G/L Account,Item,Resource', Comment = 'pl-PL=Konto K/G,Zapas,Zasób';
        }
        field(40; "No."; Code[20])
        {
            Caption = 'No.', Comment = 'pl-PL=Nr';
            TableRelation = if (Type = const("G/L Account")) "G/L Account"
            else if (Type = const(Item)) Item
            else if (Type = const(Resource)) Resource;
        }
        field(50; Amount; Decimal)
        {
            Caption = 'Amount', Comment = 'pl-PL=Kwota';
        }
    }

    keys
    {
        key(PK; "Line No.")
        {
            Clustered = true;
        }
    }
}
