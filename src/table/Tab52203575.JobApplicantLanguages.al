table 52203575 "Job Applicant Languages"
{

    fields
    {
        field(1; "Profile No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; Language; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(4; Read; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(5; Write; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(6; Speak; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Profile No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

