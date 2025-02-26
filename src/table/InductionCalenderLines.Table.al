table 52203559 "Induction Calender Lines"
{

    fields
    {
        field(1; "Calender Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(3; "End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(4; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Initialized';
            OptionMembers = New,Initialized;
        }
    }

    keys
    {
        key(Key1; "Calender Code", "Start Date")
        {
        }
    }

    fieldgroups
    {
    }
}

