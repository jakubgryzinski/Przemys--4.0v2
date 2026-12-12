page 50005 "My Customer List"
{
    Caption = 'My Customer List', Comment = 'pl-PL=Moja lista nabywców';
    PageType = List;
    SourceTable = "My Customer Table";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "My Customer Card";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Customers)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
