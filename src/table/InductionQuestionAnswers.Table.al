table 52203562 "Induction Question Answers"
{

    fields
    {
        field(1; "Question Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(2; Answer; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Question Line No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

