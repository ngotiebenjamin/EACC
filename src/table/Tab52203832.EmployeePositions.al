table 52203832 "Employee Positions"
{
    DataClassification = ToBeClassified;
    LookupPageId = "Employee Positions";
    DrillDownPageId = "Employee Positions";

    fields
    {
        field(1; "Position Code"; Code[20])
        {
            DataClassification = ToBeClassified;

        }
        field(2; "Position Name"; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Position Description"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Job Grade"; Code[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HR Jobs";
        }
        field(5; "Reporting 1"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HR Jobs";
        }
        field(6; "Reporting 2"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "HR Jobs";
        }
    }
    keys
    {
        key(Key1; "Position Code")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Position Code", "Position Name")
        {
        }
        fieldgroup(Brick; "Position Code", "Position Name")
        {
        }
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