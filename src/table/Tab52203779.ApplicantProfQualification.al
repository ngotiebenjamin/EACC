table 52203779 "Applicant Prof Qualification"
{
    Caption = 'Applicant Professional Qualification';
    LookupPageId = "Applicant Prof Qualifications";
    DrillDownPageId = "Applicant Prof Qualifications";
    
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
            TableRelation = "Professional Level".Level;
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
        field(12;Institution; Text[250])
        {
            Caption = 'Institution/Company';
            
        }
        field(13;"Certificate No"; Text[50])
        {
            Caption = 'Certificate No.';
            
        }
        field(14;Ongoing; Boolean)
        {
            Caption = 'Ongoing';
            
        }
      
    }
    keys
    {
        key(PK; "Job Applicant No", "Line No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        ApplicantCertifications: Record "Applicant Prof Qualification";
    begin
        ApplicantCertifications.Reset();
        ApplicantCertifications.SetRange("Job Applicant No", Rec."Job Applicant No");
        if ApplicantCertifications.FindLast() then
            "Line No." := ApplicantCertifications."Line No." + 3;
    end;
}
