table 52203683 "Salary Advance Rep. Schedule"
{

    fields
    {
        field(1; "Entry No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(2; "Loan No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Repayment Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(4; Paid; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(5; Month; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(6; Year; Integer)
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

