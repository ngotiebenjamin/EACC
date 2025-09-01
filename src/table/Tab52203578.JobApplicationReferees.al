table 52203578 "Job Application Referees"
{
    LookupPageId = "Job Application Referees";
    DrillDownPageId = "Job Application Referees";
    fields
    {
        field(1; "Application No"; Code[20])
        {
            
        }
        field(2; "First Name"; Text[50])
        {
            
        }
        field(3; "Middle Name"; Text[50])
        {
            
        }
        field(4; "Last Name"; Text[50])
        {
            
        }
        field(5; Instituition; Text[100])
        {
            
        }
        field(6; Position; Text[50])
        {
            
        }
        field(7; Email; Text[50])
        {
            
        }
        field(8; "Phone No."; Code[15])
        {
            
        }
        field(9; "Line No"; Integer)
        {
            AutoIncrement = true;
            
        }
        field(10; "Job Applicant No"; Code[20])
        {
            
        }
    }

    keys
    {
        key(Key1; "Application No","Job Applicant No" ,"Line No")
        {
        }
    }

    fieldgroups
    {
    }
    trigger OnInsert()
    var
        JobApplicationReferee: Record "Job Application Referees";
    begin
        JobApplicationReferee.Reset();
        JobApplicationReferee.SetRange("Application No", Rec."Application No");
        JobApplicationReferee.SetRange("Job Applicant No", Rec."Job Applicant No");
        if JobApplicationReferee.FindLast() then begin
            Rec."Line No" := JobApplicationReferee."Line No" + 1;
        end else begin
            Rec."Line No" := 1;
        end;
    end;
}

