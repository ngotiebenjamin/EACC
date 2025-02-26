table 52203701 "Succession Acceptance Entries"
{

    fields
    {
        field(1; "Succession No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(5; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Accepted,Rejected';
            OptionMembers = New,Accepted,Rejected;
        }
        field(6; "Rejection Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Succession Calender"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Succession Job"; Code[100])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Succession No", "Employee No")
        {
        }
    }

    fieldgroups
    {
    }
}

