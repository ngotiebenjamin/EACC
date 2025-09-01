page 52203996 "Due Diligence"
{
    ApplicationArea = All;
    Caption = 'Due Diligence';
    PageType = Card;
    SourceTable = "Requisition Due Diligence";
    
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                
                field("Requisition No."; Rec."Requisition No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Requisition No. field.', Comment = '%';
                }
                field("Job Code"; Rec."Job Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Job Code field.', Comment = '%';
                }
                field("Job Description"; Rec."Job Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Job Description field.', Comment = '%';
                }
                field("Requisition Purpose"; Rec."Requisition Purpose")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Requisition Purpose field.', Comment = '%';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Start Date field.', Comment = '%';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the End Date field.', Comment = '%';
                }
            }
            part("Due Diligence Criteria"; "Due Diligence Criteria")
            {
                UpdatePropagation = Both;
                ApplicationArea = All;
                Caption = 'Criteria';
                SubPageLink = "Requisition No." = field("Requisition No.");
            }
             part("Due Diligence Lines"; "Due Diligence Lines")
        {
            UpdatePropagation = Both;
            ApplicationArea = All;
            Caption = 'Lines';
            SubPageLink = "Requisition No." = field("Requisition No.");
        }
        }
       
    }
    actions
    {
        area(Processing)
        {
            action(Submit)
            {
                Promoted = true;
                PromotedCategory = Process;
                ApplicationArea = All;
                Caption = 'Suggest Candidates';
                Image = Suggest;
                trigger OnAction()
                begin
                    ShortListing.SuggestDueDiligenceCandidates(Rec."Requisition No.");
                end;
            }
            action("Due Diligence Report")
            {
                Promoted = true;
                PromotedCategory = Report;
                ApplicationArea = All;
                Caption = 'Due Diligence Report';
                Image = Report;
                trigger OnAction()
                begin
                    ShortListing.RunDueDiligenceReport(Rec."Requisition No.");
                end;
            }
        }
    }
    var
    Shortlisting: Codeunit "Shortlisting Management";
}
