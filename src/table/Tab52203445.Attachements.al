table 52203445 Attachements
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
            TableRelation = "Leave Type Attachement Names"."Attachement Name";
        }
        field(3; "File path"; Text[250])
        {
            DataClassification = CustomerContent;
            ExtendedDatatype = URL;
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

