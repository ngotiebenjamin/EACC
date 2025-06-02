table 52203811 "Applicant Document"
{
    Caption = 'Applicant Documents';
    LookupPageId = "Applicant Documents";
    DrillDownPageId = "Applicant Documents";
    fields
    {
        field(1; "Applicant No."; Code[20])
        {
            Caption = 'Applicant No.';
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; "Document Type"; Text[50])
        {
            Caption = 'Document Type';
            TableRelation = "Recruitment Document".Document;
        }
        field(4; Attachment; Text[250])
        {
            Caption = 'Attachment';
            
        }
    }
    keys
    {
        key(PK; "Applicant No.","Line No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
    ApplicantDocument: Record "Applicant Document";
    begin
        ApplicantDocument.Reset();
        ApplicantDocument.SetRange("Applicant No.", "Applicant No.");
        if ApplicantDocument.FindLast() then
            "Line No." := ApplicantDocument."Line No." + 1
        else
            "Line No." := 1; // Start with line number 1 if no previous records exist
    end;
}
