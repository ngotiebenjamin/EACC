page 52203431 "Applicant Prof Qualifications"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Applicant Prof Qualification";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
                field(Institution;Rec.Institution)
                {
                    Caption = 'Institution';
                    Applicationarea = all;
                }
                field("Certificate No";Rec."Certificate No")
                {
                    Caption = 'Certificate No.';
                    Applicationarea = all;
                }
                field("Date Attained"; Rec."Date Attained")
                {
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
                field(Ongoing;Rec.Ongoing)
                {
                    Caption = 'Ongoing';
                    Applicationarea = all;
                }
                field(Specialization; Rec.Specialization)
                {
                    Caption = 'Specialization';
                    Applicationarea = all;
                }
                field("Attachement path"; Rec."Attachement path")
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

