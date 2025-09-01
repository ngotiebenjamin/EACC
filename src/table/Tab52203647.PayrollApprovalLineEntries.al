table 52203647 "Payroll Approval Line Entries"
{

    fields
    {
        field(1; "Payroll Period"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Payroll Period", "Employee No.")
        {
        }
    }

    fieldgroups
    {
    }
}

