page 52203657 "Job Applicant Work Exp."
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Applicant Work Experience";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Applicant No";Rec."Applicant No")
                {
                    Applicationarea = all;
                }
                field(Sector; Rec.Sector)
                {
                    Applicationarea = all;
                }
                field(Position; Rec.Position)
                {
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                field(Institution; Rec.Institution)
                {
                    Applicationarea = all;
                }
                field("Job Responsibility"; Rec."Job Responsibility")
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    Applicationarea = all;
                }
                field("Currently Working Here"; Rec."Currently Working Here")
                {
                    Applicationarea = all;
                }
                field("Allowed To Contact Employer"; Rec."Allowed To Contact Employer")
                {
                    Applicationarea = all;
                }
                field(Attachment; Rec.Attachment)
                {
                    ApplicationArea = All;
                    Caption = 'Attachment';
                    //Editable = false;
                    trigger OnDrillDown()
                    begin
                        Hyperlink(Rec.Attachment);
                    end;
                }
            }
        }
    }

    actions{
        area(Processing)
        {
            action(Upload)
            {
                ApplicationArea = All;
                Caption = 'Upload';
                Image = Import;
                ToolTip = 'Upload Referee Details';
                trigger OnAction()
                var
                    SharepointIntegration: Codeunit "SharePoint Integration";
                begin
                   Rec.Attachment := SharepointIntegration.UploadApplicantFile(Rec."Applicant No");
                end;
            }
        }
    }
}

