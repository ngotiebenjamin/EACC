table 52203527 "Exit Questionnares"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee No"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Exit No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(4; Question; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(5; Answer; Text[250])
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

