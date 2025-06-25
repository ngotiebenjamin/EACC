page 52203995 "Applicant Documents"
{
    ApplicationArea = All;
    Caption = 'Applicant Documents';
    PageType = ListPart;
    SourceTable = "Applicant Document";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Applicant No."; Rec."Applicant No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Applicant No. field.', Comment = '%';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Document Type field.', Comment = '%';
                }
                field(Attachment; Rec.Attachment)
                {
                    //Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Attachment field.', Comment = '%';
                    trigger OnDrillDown()
                    begin
                        Hyperlink(Rec.Attachment);
                    end;
                }
                field("Line No.";Rec."Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line No. field.', Comment = '%';
                }
                field(Mandatory;Rec.Mandatory)
                {
                    ApplicationArea = All;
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
                   Rec.Attachment := SharepointIntegration.UploadApplicantFile(Rec."Applicant No.");
                   Rec.Modify();
                end;
            }
            action("Retrieve Document")
            {
                ApplicationArea = All;
                Caption = 'Retrieve Document';
                Image = Download;
                ToolTip = 'Retrieve Document';
                trigger OnAction()
                var
                    SharepointIntegration: Codeunit "SharePoint Integration";
                begin
                    if Rec.Attachment <> '' then begin
                        SharepointIntegration.DownloadFile(Rec.Attachment);
                    end else
                        Error('No attachment found for Applicant No. %1', Rec."Applicant No.",'Name');
                end;
            }
        }
    }
}
