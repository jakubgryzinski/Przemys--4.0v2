table 50000 Vehicle
{

    fields
    {
        field(10; Model; Code[20])
        {
            DataClassification = ToBeClassified;

        }

        field(20; VIN; Code[20])
        {
            DataClassification = ToBeClassified;

        }

        field(30; Description; Code[30])
        {
            DataClassification = ToBeClassified;

        }
    }

    keys
    {
        key(Key1; MyField)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}