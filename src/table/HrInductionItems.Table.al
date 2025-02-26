table 52203542 "Hr Induction Items"
{

    fields
    {
        field(1; "Induction Item"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(2; Department; Code[50])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Induction Item", Department)
        {
        }
    }

    fieldgroups
    {
    }
}

