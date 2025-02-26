table 52203502 "Employee Exit Questions"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(2; Question; Text[250])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

