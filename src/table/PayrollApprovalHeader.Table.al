table 52203646 "Payroll Approval Header"
{

    fields
    {
        field(1; "Period Name"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Start Date"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(3; "End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Created By"; Code[100])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Created On"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(9; "Period Month"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(10; "Period Year"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(11; "Opened By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Start Date")
        {
        }
    }

    fieldgroups
    {
    }
}

