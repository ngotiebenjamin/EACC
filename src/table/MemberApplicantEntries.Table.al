table 52203635 "Member Applicant Entries"
{

    fields
    {
        field(1; "Interview No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Member No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Applicant No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Applicant Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Profile No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        
    }

    keys
    {
        key(Key1; "Interview No", "Member No", "Applicant No")
        {
        }
    }

    fieldgroups
    {
    }
}

