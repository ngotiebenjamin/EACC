table 52203462 "Contract Documents"
{

    fields
    {
        field(2; Name; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(3; "File path"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Document No.", Name)
        {
        }
    }

    fieldgroups
    {
    }
}

