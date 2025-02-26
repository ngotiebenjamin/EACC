table 52203503 "Employee Hobbies"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Hobby Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Hobby Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No", "Hobby Code")
        {
        }
    }

    fieldgroups
    {
    }
}

