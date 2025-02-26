table 52203447 "Basic Pay Configuration"
{

    fields
    {
        field(1; Scale; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(2; Amount; Decimal)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; Scale)
        {
        }
    }

    fieldgroups
    {
    }
}

