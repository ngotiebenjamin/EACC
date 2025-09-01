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
            trigger OnValidate()
            var
                RecDocument: Record "Recruitment Document";
                ApplicantDocument: Record "Applicant Document";
            begin
                if Rec."Document Type" = '' then
                    exit;
                ApplicantDocument.Reset();
                ApplicantDocument.SetRange("Applicant No.",Rec."Applicant No.");
                ApplicantDocument.SetRange("Document Type",Rec."Document Type");
                ApplicantDocument.SetFilter("Line No.", '<>%1', Rec."Line No.");
                if ApplicantDocument.FindFirst() then
                    Error('Document Type %1 already exists', Rec."Document Type");
                if RecDocument.Get("Document Type") then begin
                    Rec.Mandatory := RecDocument.Mandatory;
                end;
            end;
        }
        field(4; Attachment; Text[250])
        {
            Caption = 'Attachment';

        }
        field(5; Mandatory; Boolean)
        {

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
