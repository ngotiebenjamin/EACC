table 52203595 "KRA List"
{

    fields
    {
        field(1; Department; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
            DataClassification = CustomerContent;
        }
        field(2; "KRA Description"; Text[200])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Entry No")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Department, "KRA Description")
        {
        }
    }

    var
        Departments: Record "Training Attended Prev. Year";
}

