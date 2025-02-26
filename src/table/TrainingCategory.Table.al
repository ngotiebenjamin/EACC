table 52203718 "Training Category"
{
    DrillDownPageID = "Training Category";
    LookupPageID = "Training Category";

    fields
    {
        field(1; "Category Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Category Description"; Text[70])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Category Code")
        {
        }
    }

    fieldgroups
    {
    }
}

