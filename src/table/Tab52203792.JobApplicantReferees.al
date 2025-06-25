table 52203792 "Job Applicant Referees"
{
    Caption = 'Job Applicant Referees';
    
   LookupPageId = "Job Applicant Referees";
    DrillDownPageId = "Job Applicant Referees";
    fields
    {
         field(1; "Job Applicant No"; Code[20])
        {
            
        }
        field(2; "First Name"; Text[50])
        {
           trigger OnValidate()
           begin
            Name  := FullName;
           end; 
        }
        field(3; "Middle Name"; Text[50])
        {
            trigger OnValidate()
           begin
            Name  := FullName;
           end; 
        }
        field(4; "Last Name"; Text[50])
        {
            trigger OnValidate()
           begin
            Name  := FullName;
           end; 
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
        field(10;Attachment;Text[250])
        {
            Caption = 'Attachment';
            ExtendedDatatype = URL;
        }
        field(11;Name;Text[200])
        {
            
        }
       
    }

    keys
    {
        key(Key1;"Job Applicant No" ,"Line No")
        {
        }
    }

    fieldgroups
    {
    }
    trigger OnInsert()
    var
    ApplicantReferees: Record "Job Applicant Referees";
    begin
        ApplicantReferees.Reset();
        ApplicantReferees.SetRange("Job Applicant No", "Job Applicant No");
        if ApplicantReferees.FindLast() then
            "Line No" := ApplicantReferees."Line No" + 1
        else
            "Line No" := 1;
    end;

    Procedure FullName():Text
    var
    Name:Text;
    begin
        if Rec."First Name" <> '' then
        Name := Rec."First Name";
        if Rec."Middle Name" <> '' then
        Name += ' ' + Rec."Middle Name";
        if Rec."Last Name" <> ' ' then
        Name += ' ' + Rec."Last Name";
        exit(Name);
    end;
}

