table 52203645 "P9 Years"
{

    fields
    {
        field(1; "Period Year"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(2;"Tax Table";Code[10])
        {
            TableRelation = "Bracket Table"."Table Code";
        }
    }

    keys
    {
        key(Key1; "Period Year")
        {
        }
    }

    fieldgroups
    {
    }
}

