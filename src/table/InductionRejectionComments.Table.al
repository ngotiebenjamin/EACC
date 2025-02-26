table 52203565 "Induction Rejection Comments"
{
    DrillDownPageID = "Induction Rejection Comments";
    LookupPageID = "Induction Rejection Comments";

    fields
    {
        field(1; "Entry No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(2; "HOD No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "HOD Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Rejection Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(5; Section; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Induction No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Entry No", "Induction No")
        {
        }
    }

    fieldgroups
    {
    }
}

