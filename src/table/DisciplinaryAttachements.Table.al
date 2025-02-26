table 52203471 "Disciplinary Attachements"
{

    fields
    {
        field(1; "Document No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; Name; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(3; "File path"; Text[250])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Document No", Name)
        {
        }
    }

    fieldgroups
    {
    }
}

