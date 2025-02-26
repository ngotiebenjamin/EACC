table 52203517 "Employee Reporting Lines"
{

    fields
    {
        field(1; No; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee No"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Employee Name"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(4; Level; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Line Manager,Overview Manager';
            OptionMembers = " ","Line Manager","Overview Manager";
        }
    }

    keys
    {
        key(Key1; No)
        {
        }
    }

    fieldgroups
    {
    }
}

