page 50002 "Blank Page"
{
    Caption = 'Blank Page', Comment = 'pl-PL=Pusta strona';
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = Customer;

    layout
    {
        area(Content)
        {
            field(Name; Rec.Name)
            {
                ApplicationArea = All;
            }
            field("Print Statements"; Rec."Print Statements")
            {
                ApplicationArea = All;
            }
            repeater(Customers)
            {
                field(CustomerName; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
