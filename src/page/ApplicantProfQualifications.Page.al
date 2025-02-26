page 52203431 "Applicant Prof Qualifications"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Job Applicant Qualification";
    SourceTableView = WHERE(Nature = CONST(Professional));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No."; Rec."Employee No.")
                {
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
                field(Specialization; rec.Description)
                {
                    Caption = 'Specialization';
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

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Nature := rec.Nature::Professional;
    end;
}

