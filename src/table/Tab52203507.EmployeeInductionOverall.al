table 52203507 "Employee Induction Overall"
{

    fields
    {
        field(1; "Induction No"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Induction Item"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Expected Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Expected End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(5; "Expected Start Time"; Time)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Expected End Time"; Time)
        {
            DataClassification = CustomerContent;
        }
        field(7; Attended; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(8; "Reason for Failure"; Text[20])
        {
            DataClassification = CustomerContent;
        }
        field(9; "Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(10; "Employee comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(11; "Inductor Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(12; Section; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(13; "Is Mandatory"; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Induction No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

