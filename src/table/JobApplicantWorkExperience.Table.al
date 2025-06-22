table 52203579 "Job Applicant Work Experience"
{
    LookupPageId = "Job Application Work Exp.";
    DrillDownPageId = "Job Application Work Exp.";

    fields
    {
        field(1; "Job Application No"; Code[20])
        {
            
        }
        field(2; Position; Code[100])
        {
            
        }
        field(3; "Job Description"; Text[200])
        {
            
        }
        field(4; Institution; Code[100])
        {
            
        }
        field(5; Period; DateFormula)
        {
            
        }
        field(6; "Job Responsibility"; Text[250])
        {
            
        }
        field(7; "Line No"; Integer)
        {
            AutoIncrement = true;
            
        }
        field(8; "Start Date"; Date)
        {
            
        }
        field(9; "End Date"; Date)
        {
            
        }
        field(10; "Currently Working Here"; Boolean)
        {
            trigger OnValidate()
            begin
                if Rec."Currently Working Here" then
                    Rec."End Date" := 0D
                else
                    Rec."End Date" := Today;
            end;
        }
        field(11; "Allowed To Contact Employer"; Boolean)
        {
            
        }
        field(12; Sector; Text[50])
        {
            
            TableRelation = "Experience Sector";
        }
        field(13;"Job Applicant No"; Code[20])
        {
            
        }
    }

    keys
    {
        key(Key1; "Job Application No", "Job Applicant No","Line No")
        {
        }
    }
     fieldgroups
    {
    }
    trigger OnInsert()
    var
    WorkExperience: Record "Job Applicant Work Experience";
    begin
        WorkExperience.Reset();
        WorkExperience.SetRange("Job Application No", "Job Application No");
        WorkExperience.SetRange("Job Applicant No", "Job Applicant No");
        if WorkExperience.FindLast() then
            "Line No" := WorkExperience."Line No" + 1
        else
            "Line No" := 1;
    end;

   
}

