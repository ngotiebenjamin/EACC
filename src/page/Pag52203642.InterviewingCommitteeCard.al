page 52203642 "Interviewing Committee Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Interviewing Committee";
    PromotedActionCategories = 'New,Process,Reports,Request Approval,Approval,Report Approval,Due Diligence';

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = PageEditable;
                field(No; Rec.No)
                {
                    Applicationarea = all;
                }
                field("Requisition No"; Rec."Requisition No")
                {
                    Applicationarea = all;
                }
                field("Job Code"; Rec."Job Code")
                {
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                field("Requisition Purpose"; Rec."Requisition Purpose")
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
            }
            field(Recommendation;Rec.Recommendation)
            {
                ApplicationArea = All;
                Caption = 'Committee Recommendation';
                ToolTip = 'Recommendation for the interview committee.';
                Editable = QuestionsEditable;
                MultiLine =true;
            }
            part(Control8; "Interviewing Committee Members")
            {
               // Editable = PageEditable;
                ApplicationArea = All;
                SubPageLink = "Interview No" = FIELD(No);
            }
            part(Control12; "Requisition Questions")
            {
                Editable = QuestionsEditable;
                ApplicationArea = All;
                SubPageLink = "Requisition No" = FIELD("Requisition No");
            }
        }
        area(factboxes)
        {
            part("Attached Documents"; "Document Attachment Factbox")
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID" = const(Database::"Interviewing Committee"),
                "Document Type" = const("Interview Committee"),
                              "No." = field(No);
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Generate Entries")
            {
                Image = CreateInteraction;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to generate entries') then
                        exit;

                    Shortlisting.GenerateApplicantInterviewEntries(Rec."Requisition No");
                end;
            }
            action("Calculate Score")
            {
                Image = Calculate;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to calculate the scores?') then
                        exit;

                   Shortlisting.CalculateInterviewScore(Rec.No);
                end;
            }
            action("Interview Card")
            {
                Image = ContactPerson;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                trigger OnAction()
                var
                    JobInterview: Record "Job Interview";
                begin
                    Rec.TestField("Requisition No");
                    JobInterview.Reset();
                    JobInterview.SetRange("Requisition No", Rec."Requisition No");
                    if JobInterview.FindFirst() then begin
                        Page.Run(Page::"Interview Card", JobInterview);
                    end
                    else begin
                        JobInterview.Init();
                        JobInterview."Requisition No" := Rec."Requisition No";
                        JobInterview."Job description" := Rec."Job Description";
                        JobInterview."Start Date" := Rec."Start Date";
                        JobInterview."End Date" := Rec."End Date";
                        JobInterview."Job Purpose" := Rec."Requisition Purpose";
                        JobInterview.Source := JobInterview.Source::"Job Application";
                        JobInterview.Insert(true);
                        Page.Run(Page::"Interview Card", JobInterview);
                    end;
                end;
            }
            action("Copy From Shortlist")
            {
                Image = Copy;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Enabled = PageEditable;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to copy') then
                        exit;
                    JobAplicationManagement.IanCopyCommittee(Rec."Requisition No", Rec.No);
                    Message('Done');
                end;
            }
            action("Interview Report")
            {
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;

                trigger OnAction()
                var
                   InterviewingCommittee: Record "Interviewing Committee";
                begin
                    Rec.TestField("Requisition No");
                    InterviewingCommittee.Reset();
                    InterviewingCommittee.SetRange("Requisition No", Rec."Requisition No");
                    if InterviewingCommittee.FindFirst() then begin
                        Report.Run(Report::"Interviewing Report", true, true, InterviewingCommittee);
                    end
                    else
                        Error('No entries found for the selected Requisition No.');
                end;
            }
            action("Detailed Interview Report")
            {
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    InterviewingCommittee: Record "Interviewing Committee";
                begin
                    Rec.TestField("Requisition No");
                    InterviewingCommittee.Reset();
                    InterviewingCommittee.SetRange("Requisition No", Rec."Requisition No");
                    if InterviewingCommittee.FindFirst() then begin
                        Report.Run(Report::"Detailed Interview Report", true, true, InterviewingCommittee);
                    end
                    else
                        Error('No entries found for the selected Requisition No.');
                end;
            }
            action("Interviewing Committee Report")
            {
                Image = Report;
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    InterviewingCommittee: Record "Interviewing Committee";
                begin
                    Rec.TestField("Requisition No");
                    InterviewingCommittee.Reset();
                    InterviewingCommittee.SetRange("Requisition No", Rec."Requisition No");
                    if InterviewingCommittee.FindFirst() then begin
                        Report.Run(Report::"Detailed Interview Matrix", true, true, InterviewingCommittee);
                    end
                    else
                        Error('No entries found for the selected Requisition No.');
                end;
            }
              group("Request Approval")
            {
                Caption = 'Request Approval';
                action(SendApprovalRequest)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Send A&pproval Request';
                    Enabled = NOT OpenApprovalEntriesExist AND CanRequestApprovalForFlow;
                    Image = SendApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    ToolTip = 'Request approval of the document.';

                    trigger OnAction()
                    var
                        ApprovalsMgmtExt: Codeunit "Approvals Mgmt. Ext";
                        VarVariant: Variant;
                    begin
                        VarVariant := Rec;
                        Rec.TestField("Approval Status", Rec."Approval Status"::New);
                        IF ApprovalsMgmtExt.CheckInterviewCommitteeApprovalsWorkflowEnabled(Rec) THEN
                            ApprovalsMgmtExt.OnSendInterviewCommitteeForApproval(Rec)
                    end;
                }
                action(CancelApprovalRequest)
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Cancel Approval Re&quest';
                    Enabled = CanCancelApprovalForRecord OR CanCancelApprovalForFlow;
                    Image = CancelApprovalRequest;
                    Promoted = true;
                    PromotedCategory = Category4;
                    ToolTip = 'Cancel the approval request.';

                    trigger OnAction()
                    var
                        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
                        ApprovalsMgmtExt: Codeunit "Approvals Mgmt. Ext";
                        VarVariant: Variant;
                    begin
                        Rec.TestField("Approval Status", Rec."Approval Status"::"Pending Approval");//"Approval Status" must be open.
                        VarVariant := Rec;
                        Rec.TestField("Approval Status", Rec."Approval Status"::"Pending Approval");
                        if ApprovalsMgmtExt.CheckInterviewCommitteeApprovalsWorkflowEnabled(Rec) then
                            ApprovalsMgmtExt.OnCancelInterviewCommitteeApprovalRequest(Rec);
                        WorkflowWebhookMgt.FindAndCancel(Rec.RecordId);
                    end;
                }
                action("&Approvals")
                {
                    ApplicationArea = Basic;
                    Caption = '&Approvals';
                    Image = Approvals;
                    Promoted = true;
                    PromotedCategory = Category5;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
                    end;
                }
            }
            group(Approval)
            {
                Caption = 'Approval';
                action(ApproveCommittee)
                {
                    ApplicationArea = Basic;
                    Caption = 'Approve';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    ToolTip = 'Approve the requested changes.';
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId);
                    end;
                }
                action(RejectCommitteeApproval)
                {
                    ApplicationArea = Basic;
                    Caption = 'Reject';
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    ToolTip = 'Reject the approval request.';
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RecordId);
                    end;
                }
                action(Delegate)
                {
                    ApplicationArea = Basic;
                    Caption = 'Delegate';
                    Image = Delegate;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedOnly = true;
                    ToolTip = 'Delegate the approval to a substitute approver.';
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    begin
                        ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId);
                    end;
                }
                action(Comment)
                {
                    ApplicationArea = Basic;
                    Caption = 'Comments';
                    Image = ViewComments;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedOnly = true;
                    ToolTip = 'View or add comments for the record.';
                    Visible = OpenApprovalEntriesExistForCurrUser;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
                action("Submit Interview Committee")
                {
                    ApplicationArea = Basic;
                    Caption = 'Submit Interview To CEO';
                    Image = SendTo;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    ToolTip = 'Submit the interview committee for approval.';
                    Visible = SubmitVisible;

                    trigger OnAction()
                    begin
                        Shortlisting.SubmitInterviewingCommitteeToCEO(Rec.No);
                    end;
                }
                action(ApproveCommitteeReport)
                {
                    ApplicationArea = Basic;
                    Caption = 'Approve Committee Report';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    ToolTip = 'Approve the committee report.';
                    Visible = CEOApprovalVisible;

                    trigger OnAction()
                    begin
                        Shortlisting.ApproveInterviewing(Rec.No);
                    end;
                }
                action(RejectCommitteeReport)
                {
                    ApplicationArea = Basic;
                    Caption = 'Reject Committee Report';
                    Image = Reject;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    PromotedOnly = true;
                    ToolTip = 'Reject the committee report.';
                    Visible = CEOApprovalVisible;

                    trigger OnAction()
                    begin
                        Shortlisting.RejectInterviewing(Rec.No);
                    end;
                }
                action("Due Diligence")
                {
                    ApplicationArea = Basic;
                    Caption = 'Due Diligence';
                    Image = CreateInteraction;
                    Promoted = true;
                    PromotedCategory = Category7;
                    Visible = ApprovedVisible;
                    PromotedIsBig = true;
                    ToolTip = 'Create Due Diligence for the Interviewing Committee.';

                    trigger OnAction()
                    var
                        RequisitionDueDiligence: Record "Requisition Due Diligence";
                        DueDiligenceLines: Record "Due Diligence Lines";
                    begin
                        RequisitionDueDiligence.Reset();
                        RequisitionDueDiligence.SetRange("Requisition No.", Rec."Requisition No");
                        if RequisitionDueDiligence.FindFirst() then begin
                            Page.Run(Page::"Due Diligence", RequisitionDueDiligence);
                            exit;
                        end else begin
                        RequisitionDueDiligence.Init();
                        RequisitionDueDiligence."Requisition No." := Rec."Requisition No";
                        RequisitionDueDiligence."Job Code" := Rec."Job Code";
                        RequisitionDueDiligence."Job Description" := Rec."Job Description";
                        RequisitionDueDiligence."Requisition Purpose" := Rec."Requisition Purpose";
                        
                        RequisitionDueDiligence.Insert(true);
                        Page.Run(Page::"Due Diligence", RequisitionDueDiligence);
                        end;
 
                    end;
                }
                 action("Due Diligence Report")
            {
                ApplicationArea = All;
                Caption = 'Due Diligence Report';
                Image = Report;
                Promoted = true;
                PromotedCategory =Category7;
                trigger OnAction()
                begin
                    ShortListing.RunDueDiligenceReport(Rec."Requisition No");
                end;
            }

            }
        }
    }

    var
        JobAplicationManagement: Codeunit "Job Application Management";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExistCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        CanCancelApprovalForRecord: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;
        QuestionsEditable: Boolean;
        PageEditable: Boolean;
        Shortlisting: Codeunit "Shortlisting Management";
        SubmitVisible: Boolean;
        CEOApprovalVisible: Boolean;
        OpenEditable: Boolean;
        ApprovedVisible: Boolean;


    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
    end;

    trigger OnOpenPage()
    begin
        SetControlAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        SetControlAppearance;
    end;


    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        DocumentErrorsMgt: Codeunit "Document Errors Mgt.";
        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
        ApprovalsMgmtExt: Codeunit "Approvals Mgmt. Ext";
    begin
        if Rec."Approval Status" <> Rec."Approval Status"::New then begin
            PageEditable := false;
        end
        else begin
            PageEditable := true;
        end;
        if (Rec."Approval Status" = Rec."Approval Status"::Approved) then
            if (Rec.Status = Rec.Status::Draft) then
                QuestionsEditable := true
            else
                QuestionsEditable := false;
         if Rec.Status = Rec.Status::Approved then
            SubmitVisible := true
        else
            SubmitVisible := false;
        if Rec.Status = Rec.Status::Draft then
            SubmitVisible := true
        else
            SubmitVisible := false;
        case Rec.Status of
            Rec.Status::Rejected,
            Rec.Status::Draft:
                begin
                    SubmitVisible := true;
                    CEOApprovalVisible := false;
                    ApprovedVisible := false;
                end;
            Rec.Status::Submitted:
                begin
                    CEOApprovalVisible := true;
                    SubmitVisible := false;
                    ApprovedVisible := false;
                    CurrPage.Editable(false);
                end;
            Rec.Status::Approved:
                begin
                    OpenEditable := false;
                    CEOApprovalVisible := false;
                    ApprovedVisible := true;
                    CurrPage.Editable(false);
                end;
        end;
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RecordId);
        WorkflowWebhookMgt.GetCanRequestAndCanCancel(Rec.RecordId, CanRequestApprovalForFlow, CanCancelApprovalForFlow);
        CanRequestApprovalForFlow := ApprovalsMgmtExt.HasApprovalEntries(Rec.RecordId);
    end;
}

