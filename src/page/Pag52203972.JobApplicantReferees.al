page 52203972 "Job Applicant Referees"
{
    ApplicationArea = All;
    Caption = 'Job Applicant Referees';
    PageType = ListPart;
    SourceTable = "Job Applicant Referees";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                 field("Job Applicant No";Rec."Job Applicant No")
                {
                    Applicationarea = all;
                }
                field("First Name"; Rec."First Name")
                {
                    Applicationarea = all;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    Applicationarea = all;
                }
                field("Last Name"; Rec."Last Name")
                {
                    Applicationarea = all;
                }
                field(Name;Rec.Name)
                {
                    Applicationarea = all;
                }
                field(Instituition; Rec.Instituition)
                {
                    Applicationarea = all;
                }
                field(Position; Rec.Position)
                {
                    Applicationarea = all;
                }
                field(Email; Rec.Email)
                {
                    Applicationarea = all;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field(Attachment; Rec.Attachment)
                {
                    ApplicationArea = All;
                    Caption = 'Attachment';
                 //   Editable = false;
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
                    Rec.Attachment := SharepointIntegration.UploadApplicantFile(Rec."Job Applicant No");
                    Rec.Modify();
                end;
            }
        }
    }
}
