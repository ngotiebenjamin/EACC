table 52203506 "Employee Induction LinesI"
{

    fields
    {
        field(1; "Induction No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Expected Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(5; "Expexted End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Expected Start Time"; Time)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Expected End Time"; Time)
        {
            DataClassification = CustomerContent;
        }
        field(8; Attended; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(9; "Reason For Absence"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(10; "Employee Comment"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(11; "Inductor Comment"; Text[250])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Induction No")
        {
        }
    }

    fieldgroups
    {
    }
}

