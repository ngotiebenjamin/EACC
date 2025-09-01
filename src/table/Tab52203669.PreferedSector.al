table 52203669 "Prefered Sector"
{

    fields
    {
        field(1; "Requisition No"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(3; Sector; Text[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "Academic Sectors".Sector;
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

