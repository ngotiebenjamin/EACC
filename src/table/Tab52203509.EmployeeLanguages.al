table 52203509 "Employee Languages"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; Language; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Hr Languages";
        }
        field(4; Read; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(5; Write; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(6; Speak; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No", Language)
        {
        }
    }

    fieldgroups
    {
    }
}

