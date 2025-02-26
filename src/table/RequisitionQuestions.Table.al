table 52203681 "Requisition Questions"
{

    fields
    {
        field(1; "Requisition No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(3; Question; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(4; Score; Decimal)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Requisition No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

