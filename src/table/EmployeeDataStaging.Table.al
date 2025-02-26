table 52203493 "Employee Data Staging"
{

    fields
    {
        field(1; "Employee No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Branch Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; Department; Code[20])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No.")
        {
        }
    }

    fieldgroups
    {
    }
}

