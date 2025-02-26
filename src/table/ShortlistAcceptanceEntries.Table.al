table 52203690 "Shortlist Acceptance Entries"
{
    DrillDownPageID = "Shortlist Member Entries";
    LookupPageID = "Shortlist Member Entries";

    fields
    {
        field(1; "Shortlist No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Applicant No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Profile No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Member No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Member Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Applicant Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Position Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(8; Agree; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
    }

    keys
    {
        key(Key1; "Shortlist No", "Applicant No", "Member No")
        {
        }
    }

    fieldgroups
    {
    }
}

