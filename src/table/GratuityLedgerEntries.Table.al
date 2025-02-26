table 52203536 "Gratuity Ledger Entries"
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
        field(5; Paid; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Period Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Period End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(8; "Date of confirmation"; Date)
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

