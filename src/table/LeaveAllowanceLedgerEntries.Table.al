table 52203601 "Leave Allowance Ledger Entries"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Payroll Period"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(3; "Payroll Year"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(4; Amount; Decimal)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No", "Payroll Year")
        {
        }
    }

    fieldgroups
    {
    }
}

