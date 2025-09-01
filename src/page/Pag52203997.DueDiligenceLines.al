page 52203997 "Due Diligence Lines"
{
    ApplicationArea = All;
    Caption = 'Due Diligence Lines';
    PageType = ListPart;
    SourceTable = "Due Diligence Lines";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Requisition No."; Rec."Requisition No.")
                {
                    Editable = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Requisition No. field.', Comment = '%';
                }
                field("Job Application No."; Rec."Job Application No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Job Application No. field.', Comment = '%';
                }
                field("Applicant No."; Rec."Applicant No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Applicant No. field.', Comment = '%';
                }
                field("Applicant Name"; Rec."Applicant Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Applicant Name field.', Comment = '%';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
            }
        }
    }
    actions{
        area(Processing)
        {
            group("Due Diligence Details")
            {
                Caption = 'Due Diligence Details';
                
                action("View Details")
                {
                    ApplicationArea = All;
                    Caption = 'View Details';
                    Image = View;
                    ToolTip = 'View the details of the due diligence lines.';
                    RunObject = page "Due Diligence Details";
                    RunPageLink = "Requisition No." = field("Requisition No."),
                                  "Job Application No." = field("Job Application No.");
                }
            }
        }
    }
}
