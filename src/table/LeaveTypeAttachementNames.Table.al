table 52203616 "Leave Type Attachement Names"
{
    DrillDownPageID = "Leave Type Attachement Names";
    LookupPageID = "Leave Type Attachement Names";

    fields
    {
        field(1; "Leave Code"; Code[100])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Attachement Name"; Code[100])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Attachement Description"; Text[250])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Leave Code", "Attachement Name")
        {
        }
    }

    fieldgroups
    {
    }
}

