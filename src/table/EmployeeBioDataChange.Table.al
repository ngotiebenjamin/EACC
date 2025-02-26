table 52203489 "Employee Bio Data Change"
{

    fields
    {
        field(1; "Change No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Phone Number"; Code[13])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Personal E-mail"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(6; "Passport No"; Code[15])
        {
            DataClassification = CustomerContent;
        }
        field(7; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Current';
            OptionMembers = New,Current;
        }
        field(8; "Physical Address"; Text[100])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Change No.", "Line No.")
        {
        }
    }

    fieldgroups
    {
    }
}

