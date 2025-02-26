table 52203656 "Payroll Historical Data"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Period Month"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(3; "Period Year"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Taxable Pay"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(5; Paye; Decimal)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No", "Period Month", "Period Year")
        {
        }
    }

    fieldgroups
    {
    }
}

