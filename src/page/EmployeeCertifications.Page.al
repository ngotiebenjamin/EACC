page 52203901 "Employee Certifications"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Employee Certifications";

    layout
    {
        area(Content)
        {
            repeater("Certifications")
            {
                field("Employee No.";Rec."Employee No.")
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
                field("Attachement path"; Rec."Attachment path")
                {
                    Editable = false;
                    Applicationarea = all;
                    trigger OnDrillDown()
                    begin
                        Hyperlink(Rec."Attachment path");
                    end;
                }
                field("Line No."; Rec."Line No.")
                {
                    Applicationarea = all;
                }
            }
        }
        area(Factboxes)
        {

        }
    }

    actions
    {
        area(Processing)
        {

        }
    }
    var
        isSoap: Boolean;

    trigger OnOpenPage()
    begin
        isSoap := (GuiAllowed = false);
    end;
}