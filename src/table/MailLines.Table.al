table 52203622 "Mail Lines"
{

    fields
    {
        field(1; "Header No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "First Name"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Full Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Company E-Mail"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(6; Sent; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Header No", "Employee No")
        {
        }
    }

    fieldgroups
    {
    }
}

