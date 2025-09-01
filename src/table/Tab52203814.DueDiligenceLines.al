table 52203814 "Due Diligence Lines"
{
    Caption = 'Due Diligence Lines';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Requisition No."; Code[20])
        {
            Caption = 'Requisition No.';
        }
        field(2; "Job Application No."; Code[20])
        {
            Caption = 'Job Application No.';
        }
        field(3; "Applicant No."; Code[20])
        {
            Caption = 'Applicant No.';
        }
        field(4; "Applicant Name"; Text[100])
        {
            Caption = 'Applicant Name';
        }
        field(5; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = New,Passed,Failed,Nullified;
            OptionCaption = 'New,Passed,Failed,Nullified';
        }
          field(6; "Email Address"; Text[40])
        {

        }
        field(7; "Phone No"; Code[50])
        {

        }
        field(8; "ID Number"; Code[50])
        {

        }
    }
    keys
    {
        key(PK; "Requisition No.","Job Application No.")
        {
            Clustered = true;
        }
    }
}
