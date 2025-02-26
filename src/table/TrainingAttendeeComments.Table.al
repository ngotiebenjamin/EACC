table 52203716 "Training Attendee Comments"
{

    fields
    {
        field(1; "Application No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Comment date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(3; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(4; Comments; Text[250])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Application No", Comments)
        {
        }
    }

    fieldgroups
    {
    }
}

