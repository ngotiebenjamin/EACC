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
}

