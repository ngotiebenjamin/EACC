table 52203515 "Employee Referees"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "First Name"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Middle Name"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Last Name"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(5; Instituition; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(6; Position; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(7; Email; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Phone No."; Code[15])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No", "First Name", "Middle Name", "Last Name")
        {
        }
    }

    fieldgroups
    {
    }
}

