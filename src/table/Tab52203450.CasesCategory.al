table 52203450 "Cases Category"
{
    DrillDownPageID = "Casess Category";
    LookupPageID = "Casess Category";

    fields
    {
        field(1; "Category Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Category Desription"; Text[250])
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

