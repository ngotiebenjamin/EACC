table 52203693 "Shortlist Member Entries"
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
        field(8; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Shortlisted,Rejected';
            OptionMembers = New,Shortlisted,Rejected;
        }
        field(9; "Rejection Comments"; Text[250])
        {
            DataClassification = CustomerContent;
            TableRelation = "Shortlist Comment";
        }
        field(10; Preference; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Shortlist Preference"."Interview Preference";

            trigger OnValidate()
            begin
                if ShortlistPreference.Get(Preference) then
                    Sequence := ShortlistPreference.Sequence;
            end;
        }
        field(11; Sequence; Integer)
        {
            DataClassification = CustomerContent;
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

    var
        ShortlistPreference: Record "Shortlist Preference";
}

