page 50007 "My Role Center"
{
    Caption = 'My Role Center', Comment = 'pl-PL=Moje centrum użytkownika';
    PageType = RoleCenter;

    layout
    {
    }

    actions
    {
        area(Sections)
        {
            group(Group1)
            {
                Caption = 'Group 1', Comment = 'pl-PL=Grupa 1';
                action(VehicleList)
                {
                    Caption = 'Vehicle List', Comment = 'pl-PL=Lista pojazdów';
                    ApplicationArea = All;
                    RunObject = page "Vehicle List";
                }
                action(SalesTransactions)
                {
                    Caption = 'Sales Transactions', Comment = 'pl-PL=Transakcje sprzedaży';
                    ApplicationArea = All;
                    RunObject = page "Sales Transactions";
                }
            }
            group(Group2)
            {
                Caption = 'Group 2', Comment = 'pl-PL=Grupa 2';
                action(MyCustomerList)
                {
                    Caption = 'My Customer List', Comment = 'pl-PL=Moja lista nabywców';
                    ApplicationArea = All;
                    RunObject = page "My Customer List";
                }
            }
        }
        area(Embedding)
        {
            action(Vehicles)
            {
                Caption = 'Vehicle List', Comment = 'pl-PL=Lista pojazdów';
                ApplicationArea = All;
                RunObject = page "Vehicle List";
            }
            action(Customers)
            {
                Caption = 'My Customer List', Comment = 'pl-PL=Moja lista nabywców';
                ApplicationArea = All;
                RunObject = page "My Customer List";
            }
        }
        area(Creation)
        {
            action(NewCustomer)
            {
                Caption = 'New Customer', Comment = 'pl-PL=Nowy nabywca';
                ApplicationArea = All;
                RunObject = page "My Customer Card";
                RunPageMode = Create;
            }
        }
        area(Processing)
        {
            action(Transactions)
            {
                Caption = 'Sales Transactions', Comment = 'pl-PL=Transakcje sprzedaży';
                ApplicationArea = All;
                RunObject = page "Sales Transactions";
            }
        }
    }
}

profile "My Profile"
{
    Caption = 'My Profile', Comment = 'pl-PL=Mój profil';
    RoleCenter = "My Role Center";
}
