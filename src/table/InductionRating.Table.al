table 52203564 "Induction Rating"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(2; Rating; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Lower Limit"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Upper Limit"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(5; Percentage; Decimal)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

