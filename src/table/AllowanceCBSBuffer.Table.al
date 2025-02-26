table 52203427 "Allowance CBS Buffer"
{

    fields
    {
        field(1; "Employee No"; Code[30])
        {
            DataClassification = CustomerContent;
        }
        field(2; "CBS Member ID"; Integer)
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

