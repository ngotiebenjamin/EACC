table 52203518 "Employee Staging Table"
{

    fields
    {
        field(1; "Employee No"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Bosa No"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Fosa No"; Code[50])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No")
        {
        }
    }

    fieldgroups
    {
    }
}

