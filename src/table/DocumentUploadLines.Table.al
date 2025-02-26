table 52203474 "Document Upload Lines"
{

    fields
    {
        field(1; No; Code[40])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(3; "Document Name"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(4; "File Path"; Text[100])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; No, "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

