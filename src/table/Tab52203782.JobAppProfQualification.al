table 52203782 "Job App Prof Qualification"
{
    Caption = 'Job Application Professional Qualification';
    LookupPageId = "Application Prof Qualification";
    DrillDownPageId = "Application Prof Qualification";
    
    fields
    {
        field(1; "Job Applicant No"; Code[20])
        {
            Caption = 'Application No.';
            
        }
        field(2; "Line No."; Integer)
        {
            //  AutoIncrement = true;
            Caption = 'Line No.';
            
        }
        field(3; Qualification; Text[250])
        {
            Caption = 'Qualification';
           
        }
        field(4; "Professional Examiner"; Text[150])
        {
            
            TableRelation = "Professional Examiners"."Professional Examiner";
        }
        
        field(5; "Date Attained"; Date)
        {
            
        }
         field(6; "Level Achieved"; Text[100])
        {
            Caption ='Level Attained/Achieved'; 
            
        }
        field(7;"From Date";Date)
        {

        }
        field(8;"To Date";Date)
        {

        }
        field(9;"Attachment path"; Text[200])
        {
            
            ExtendedDatatype = URL;
                trigger onValidate()
            begin
            if "Attachment path" <> ''then
            Attached := True;
            end;
        }
        field(10; Attached; Boolean)
        {
            
        }
        field(11; Specialization; Text[250])
        {
            Caption = 'Specialization';
            
        }
        field(12;"Job Application No";Code[20])
        {
            Caption = 'Job Application No.';
          
        }
        field(13;"Certificate No."; Code[20])
        {
            Caption = 'Certificate No.';
        }
    }
    keys
    {
        key(PK;"Job Application No", "Job Applicant No", "Line No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        ApplicantCertifications: Record "Job App Prof Qualification";
    begin
        ApplicantCertifications.Reset();
        ApplicantCertifications.SetRange("Job Application No", Rec."Job Application No");
        ApplicantCertifications.SetRange("Job Applicant No", Rec."Job Applicant No");
        if ApplicantCertifications.FindLast() then
            "Line No." := ApplicantCertifications."Line No." + 1
            else
            "Line No." := 1;
    end;
}
