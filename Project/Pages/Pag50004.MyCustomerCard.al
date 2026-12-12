page 50004 "My Customer Card"
{
    Caption = 'My Customer Card', Comment = 'pl-PL=Moja kartoteka nabywcy';
    PageType = Card;
    SourceTable = "My Customer Table";
    ApplicationArea = All;
    UsageCategory = Documents;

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
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                }
                field(Address; Rec.Address)
                {
                    ApplicationArea = All;
                }
                field(City; Rec.City)
                {
                    ApplicationArea = All;
                }
            }
            group(Other)
            {
                Caption = 'Other', Comment = 'pl-PL=Inne';
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = All;
                }
            }
            part(Comments; "My Customer Comment Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "My Customer No." = field("No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ShowCompanyName)
            {
                Caption = 'Show Company Name', Comment = 'pl-PL=Pokaż nazwę firmy';
                ApplicationArea = All;
                Image = SNInfo;

                trigger OnAction()
                begin
                    Message(CompanyName());
                end;
            }
        }
        area(Navigation)
        {
            action(Items)
            {
                Caption = 'Items', Comment = 'pl-PL=Zapasy';
                ApplicationArea = All;
                Image = Item;
                RunObject = page "Item List";
            }
        }
    }
}
