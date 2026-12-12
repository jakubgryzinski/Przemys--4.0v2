page 50003 "Test Page"
{
    Caption = 'Test Page', Comment = 'pl-PL=Strona testowa';
    ApplicationArea = All;
    UsageCategory = Documents;
    SourceTable = Item;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General', Comment = 'pl-PL=Ogólne';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
            }
            group(Details)
            {
                Caption = 'Details', Comment = 'pl-PL=Szczegóły';
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
