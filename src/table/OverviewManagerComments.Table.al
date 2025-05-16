table 52203644 "Supervisor[2] Comments"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(2; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Appraisal No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(4; Comments; Text[250])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Line No", "Employee No", "Appraisal No")
        {
        }
    }

    fieldgroups
    {
    }
}

