table 52203554 "Imported Fixed Asset Tags"
{

    fields
    {
        field(1; "Fixed Asset No"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Tag No"; Code[100])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(4; "Asset Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Entry No")
        {
        }
    }

    fieldgroups
    {
    }
}

