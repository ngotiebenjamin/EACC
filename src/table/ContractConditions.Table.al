table 52203461 "Contract Conditions"
{

    fields
    {
        field(1; "Employee No"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Contract Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(3; Condition; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No", "Contract Line No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

