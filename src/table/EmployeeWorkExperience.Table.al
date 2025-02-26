table 52203519 "Employee Work Experience"
{

    fields
    {
        field(1; "Employee No"; Code[20])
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
        field(7; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(8; "End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(9; "Current Job"; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No", Position, "Job Description", Institution)
        {
        }
    }

    fieldgroups
    {
    }
}

