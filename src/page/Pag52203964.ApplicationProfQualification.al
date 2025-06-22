page 52203964 "Application Prof Qualification"
{
    ApplicationArea = All;
    Caption = 'Application Prof Qualification';
    PageType = ListPart;
    SourceTable = "Job App Prof Qualification";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Job Application No";Rec."Job Application No")
                {
                    Applicationarea = all;
                }
                field("Job Applicant No"; Rec."Job Applicant No")
                {
                    Applicationarea = all;
                }
                field("Qualification"; Rec.Qualification)
                {
                    Caption = 'Qualification';
                    Applicationarea = all;
                }
                field("Professional Examiner"; Rec."Professional Examiner")
                {
                    Caption = 'Professional Examiner';
                    Applicationarea = all;
                }
                field("From Date"; Rec."From Date")
                {
                    Applicationarea = all;
                }
                field("To Date"; Rec."To Date")
                {
                    Applicationarea = all;
                }
                field(Specialization; Rec.Specialization)
                {
                    Caption = 'Specialization';
                    Applicationarea = all;
                }
                field("Certificate No.";Rec."Certificate No.")
                {
                    Caption = 'Certificate No.';
                    Applicationarea = all;
                }
                field("Attachement path"; Rec."Attachment path")
                {
                    Applicationarea = all;
                }
                field("Line No."; Rec."Line No.")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }

   
}

