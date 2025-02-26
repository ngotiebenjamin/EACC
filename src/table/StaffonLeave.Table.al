table 52203698 "Staff on Leave"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Leave Type"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(5; "End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(6; Reliever; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(7; Department; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Supervisor No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(9; Division; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(10; "Is HOD"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(11; Section; Code[50])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No")
        {
        }
    }

    fieldgroups
    {
    }
}

