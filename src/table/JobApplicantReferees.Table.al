table 52203578 "Job Applicant Referees"
{

    fields
    {
        field(1; "Application No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "First Name"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Middle Name"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Last Name"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(5; Instituition; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(6; Position; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(7; Email; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Phone No."; Code[15])
        {
            DataClassification = CustomerContent;
        }
        field(9; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Application No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

