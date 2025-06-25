table 52203793 "Applicant Work Experience"
{
    Caption = 'Applicant Work Experience';   
     LookupPageId = "Job Applicant Work Exp.";
    DrillDownPageId = "Job Applicant Work Exp.";

    fields
    {
        field(1; "Applicant No"; Code[20])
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
        field(6; "Job Responsibility"; Text[1050])
        {
            
        }
        field(7; "Line No"; Integer)
        {

            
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
                    Rec."End Date" := 0D // Clear end date if currently working here
                else
                    Rec."End Date" := WorkDate(); // Set end date to today if not currently working here
            end;
        }
        field(11; "Allowed To Contact Employer"; Boolean)
        {
            
        }
        field(12; Sector; Text[50])
        {
            
            TableRelation = "Experience Sector";
        }
        field(13; Attachment; Text[250])
        {
            Caption = 'Attachment';
            ExtendedDatatype = URL;
        }
       
    }

    keys
    {
        key(Key1; "Applicant No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }
    trigger OnInsert()
    var
    WorkExperience: Record "Applicant Work Experience";
    begin
        WorkExperience.Reset();
        WorkExperience.SetRange("Applicant No", Rec."Applicant No");
        if WorkExperience.FindLast() then
            Rec."Line No" := WorkExperience."Line No" + 1
        else
            Rec."Line No" := 1; // Start with line number 1 if no previous records found
    end;
}

