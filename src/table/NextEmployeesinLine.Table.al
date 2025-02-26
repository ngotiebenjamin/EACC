table 52203639 "Next Employees in Line"
{

    fields
    {
        field(1; "Succession No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";
        }
        field(3; "Employee Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Job Code"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "HR Jobs"."Job ID";
        }
        field(5; "Job Title"; Text[150])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Has Qualifications"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(7; "Reporting To Position"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(8; "Service Period Attained"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(9; "Perfomance Rating Attained"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(10; "Has Running Disciplinary"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(11; "Raised Resignation"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(12; "Has Grade"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
    }

    keys
    {
        key(Key1; "Succession No", "Employee No")
        {
        }
    }

    fieldgroups
    {
    }
}

