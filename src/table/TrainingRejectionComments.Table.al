table 52203728 "Training Rejection Comments"
{
    DrillDownPageID = "Training Rejection Comments";
    LookupPageID = "Training Rejection Comments";

    fields
    {
        field(1; "Application No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Entry No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(3; "Rejection Comment"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(4; Source; Text[70])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Application No", "Entry No")
        {
        }
    }

    fieldgroups
    {
    }
}

