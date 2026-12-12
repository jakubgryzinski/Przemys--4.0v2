page 50000 "Vehicle List"
{
    Caption = 'Vehicle List', Comment = 'pl-PL=Lista pojazdów';
    PageType = List;
    SourceTable = Vehicle;
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Vehicles)
            {
                field(Model; Rec.Model)
                {
                    ApplicationArea = All;
                }
                field(VIN; Rec.VIN)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field(Transmission; Rec.Transmission)
                {
                    ApplicationArea = All;
                }
                field("List Price"; Rec."List Price")
                {
                    ApplicationArea = All;
                }
                field("Date of Manufacturing"; Rec."Date of Manufacturing")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
