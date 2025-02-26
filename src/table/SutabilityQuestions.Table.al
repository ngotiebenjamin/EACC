table 52203709 "Sutability Questions"
{
    DrillDownPageID = "Suitability Questions";
    LookupPageID = "Suitability Questions";

    fields
    {
        field(1; "Succession No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(3; Question; Text[250])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Succession No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

