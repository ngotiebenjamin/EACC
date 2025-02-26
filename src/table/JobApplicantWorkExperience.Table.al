table 52203579 "Job Applicant Work Experience"
{

    fields
    {
        field(1; "Job Application No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; Position; Code[100])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Job Description"; Text[200])
        {
            DataClassification = CustomerContent;
        }
        field(4; Institution; Code[100])
        {
            DataClassification = CustomerContent;
        }
        field(5; Period; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Job Responsibility"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(8; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(9; "End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(10; "Currently Working Here"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(11; "Allowed To Contact Employer"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(12; Sector; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Experience Sector";
        }
    }

    keys
    {
        key(Key1; "Job Application No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

