table 52203448 "Bonus Rates"
{

    fields
    {
        field(1; Period; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(2; Multiplier; Decimal)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; Period)
        {
        }
    }

    fieldgroups
    {
    }
}

