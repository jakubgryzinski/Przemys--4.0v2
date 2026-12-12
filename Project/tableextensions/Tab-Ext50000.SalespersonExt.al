tableextension 50000 "Salesperson Ext." extends "Salesperson/Purchaser"
{
    fields
    {
        field(50000; Sales; Decimal)
        {
            Caption = 'Sales', Comment = 'pl-PL=Sprzedaż';
            FieldClass = FlowField;
            CalcFormula = sum("Sales Transaction".Amount where("Salesperson Code" = field(Code), Type = field("Type Filter")));
            Editable = false;
        }
        field(50001; "Type Filter"; Option)
        {
            Caption = 'Type Filter', Comment = 'pl-PL=Filtr typu';
            FieldClass = FlowFilter;
            OptionMembers = "G/L Account",Item,Resource;
            OptionCaption = 'G/L Account,Item,Resource', Comment = 'pl-PL=Konto K/G,Zapas,Zasób';
        }
    }
}
