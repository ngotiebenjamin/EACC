table 52203574 "Job Applicant Hobbies"
{

    fields
    {
        field(1; "Job Application No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Hobby Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Hobby Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Line No", "Hobby Code")
        {
        }
    }

    fieldgroups
    {
    }
}

