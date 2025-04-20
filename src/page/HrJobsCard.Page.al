page 52203598 "Hr Jobs Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "HR Jobs";
    PromotedActionCategories ='Home,Process,Report,Approval,Position';


    layout
    {
        area(content)
        {
            group(General)
            {
                field("Job ID"; Rec."Job ID")
                {
                    Editable = false;
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                  //  Editable = false;
                    Applicationarea = all;
                }
                field(Sequence;Rec.Sequence)
                {
                    Applicationarea = all;
                }
                field("Position Reporting to"; Rec."Position Reporting to")
                {
                    Applicationarea = all;
                }
                field("Reporting to Description"; Rec."Reporting to Description")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Occupied Positions"; Rec."Occupied Positions")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = all;
                }
                field("Global Dimension 1 Name"; Rec."Global Dimension 1 Name") { }
                field("Global Dimension 2 Name"; Rec."Global Dimension 2 Name") { }
                field(Grade; Rec.Grade)
                {
                    Applicationarea = all;
                }
                field(Pointer; Rec.Pointer)
                {
                    Visible = false;
                }
                field("Supervisor/Manager"; Rec."Supervisor/Manager")
                {
                    Applicationarea = all;
                }
                field("Supervisor Name"; Rec."Supervisor Name")
                {
                    Applicationarea = all;
                }
                field("Date Created"; Rec."Date Created")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Is Supervisor"; Rec."Is Supervisor")
                {
                    Applicationarea = all;
                }
                field("No. of Positions"; Rec.Establishment)
                {
                    Applicationarea = all;
                }
                field("Vacant Positions"; Rec."Vacant Positions")
                {
                    Editable = false;
                    ApplicationArea = all;
                }
                field("Job Purpose"; Rec."Job Purpose")
                {
                    ColumnSpan = 3;
                    MultiLine = true;
                    RowSpan = 3;
                }
                field("Key Comments"; Rec."Key Comments")
                {
                    Applicationarea = all;
                }
                field("Job Level"; Rec."Job Level")
                {
                    Applicationarea = all;
                }
                field("Critically Status"; Rec."Critically Status")
                {
                    Applicationarea = all;
                }
                field("Created By"; Rec."Created By")
                {
                    Caption = 'Created By';
                }
                field("Marked For succession"; Rec."Marked For succession")
                {
                    Applicationarea = all;
                }
            }
            part(Control1; "Position Dimensions")
            {
                ApplicationArea = All;
                SubPageLink = "Job ID" = FIELD("Job ID");
            }
            part(Control30; "Hr job requirements")
            {
                ApplicationArea = all;
                SubPageLink = "Job ID" = FIELD("Job ID");
            }
            part(Control31; "Hr Job Responsibilities")
            {
                ApplicationArea = all;
                SubPageLink = "Job ID" = FIELD("Job ID");
            }
            part(Control29; "Job Competencies")
            {
                ApplicationArea = all;
                SubPageLink = "Job ID" = FIELD("Job ID");
            }
            
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Send Approval Request")
            {
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                 Enabled = NOT OpenApprovalEntriesExist AND CanRequestApprovalForFlow;
                trigger OnAction()
                begin
                    Rec.TestField(Status, rec.Status::New);
                    Rec.TestField("Job Description");
                    // Rec.TestField("Global Dimension 1 Code");
                    // Rec.TestField("Global Dimension 2 Code");
                    if not Confirm('Are you sure you want to send the job id ' + Format(Rec."Job ID") + ' for approval?') then
                        exit;

                    /*HrJobRequirements.Reset();
                    HrJobRequirements.SETRANGE("Job ID",Rec."Job ID");
                    //HrJobRequirements.SETFILTER(Requirement,'<>%1','');
                    IF HrJobRequirements.ISEMPTY THEN
                      ERROR('You have to atleast define one job requirement');
                    
                    JobReqSpecifications.Reset();
                    JobReqSpecifications.SETRANGE("Job Id",Rec."Job ID");
                    JobReqSpecifications.SETFILTER("Requirement Specifiaction",'<>%1','');
                    IF JobReqSpecifications.ISEMPTY THEN
                      ERROR('You have to atleast define one job requirement specifications for all the listed job requirements');
                    
                    JobReqSpecifications.Reset();
                    JobReqSpecifications.SETRANGE("Job Id",Rec."Job ID");
                    JobReqSpecifications.SETFILTER("Requirement Specifiaction",'<>%1','');
                    JobReqSpecifications.SETRANGE(Score,0);
                    IF JobReqSpecifications.FindFirst() then
                      ERROR('You have to define the score for specification line no. %1',JobReqSpecifications."Line No");
                    
                    HrJobResponsibility.Reset();
                    HrJobResponsibility.SETRANGE("Job ID",Rec."Job ID");
                    HrJobResponsibility.SETFILTER("Responsibility Description",'<>%1','');
                    IF HrJobResponsibility.ISEMPTY THEN
                      ERROR('You have to atleast define one job Responsibility');
                    
                    JobRespSpecifications.Reset();
                    JobRespSpecifications.SETRANGE("Job Id",Rec."Job ID");
                    JobRespSpecifications.SETFILTER(Specifaction,'<>%1','');
                    IF JobRespSpecifications.ISEMPTY THEN
                      ERROR('You have to atleast define one job responsibilty specifications for all the listed job responsibilities');
                    */
                    if ApprovalsMgmtCust.CheckHrJobsApprovalPossible(Rec) then
                        ApprovalsMgmtCust.OnSendHrJobsForApproval(Rec);
                    CurrPage.Close();

                end;
            }
            action("Cancel Approval Request")
            {
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Enabled = CanCancelApprovalForRecord OR CanCancelApprovalForFlow;
                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::"Pending Approval");
                    if not Confirm('Are you sure you want to cancel approval request for job id ' + Format(Rec."Job ID")) then
                        exit;
                        Rec.TestField(Establishment);

                    if ApprovalsMgmtCust.CheckHrJobsApprovalPossible(Rec) then
                        ApprovalsMgmtCust.OnCancelHrJobsApprovalRequest(Rec);
                    CurrPage.Close();
                end;
            }
            action("Approval Entries")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                  ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    ApprovalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
                end;
            }
            action(Approve)
            {
                ApplicationArea = All;
                Caption = 'Approve';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                ToolTip = 'Approve the requested changes.';
                Visible = OpenApprovalEntriesExistForCurrUser;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    if not Confirm('Are you sure you want to Approve the document?') then
                        exit;
                    ApprovalsMgmt.ApproveRecordApprovalRequest(Rec.RecordId);
                    CurrPage.Close();
                end;
            }
            action(Reject)
            {
                ApplicationArea = All;
                Caption = 'Reject';
                Image = Reject;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                ToolTip = 'Reject the approval request.';
                Visible = OpenApprovalEntriesExistForCurrUser;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    if not Confirm('Are you sure you want to Reject the document?') then
                        exit;
                    ApprovalsMgmt.RejectRecordApprovalRequest(Rec.RecordId);
                    CurrPage.Close;
                end;
            }
            action(Delegate)
            {
                ApplicationArea = All;
                Caption = 'Delegate';
                Image = Delegate;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'Delegate the approval to a substitute approver.';
                Visible = OpenApprovalEntriesExistForCurrUser;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    if not Confirm('Are you sure you want to Approve the document?') then
                        exit;
                    ApprovalsMgmt.DelegateRecordApprovalRequest(Rec.RecordId);
                    CurrPage.Close();
                end;
            }
            action(Comment)
            {
                ApplicationArea = All;
                Caption = 'Comments';
                Image = ViewComments;
                Promoted = true;
                PromotedCategory = Category4;
                ToolTip = 'View or add comments for the record.';
                Visible = OpenApprovalEntriesExistForCurrUser;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    ApprovalsMgmt.GetApprovalComment(Rec);
                end;
            }
            action(Attachments)
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                Image = Attach;
                Promoted = true;
                PromotedCategory = Category5;
                ToolTip = 'Add a file as an attachment. You can attach images as well as documents.';

                trigger OnAction()
                var
                    DocumentAttachmentDetails: Page "Document Attachment Details";
                    RecRef: RecordRef;
                begin
                    RecRef.GetTable(Rec);
                    DocumentAttachmentDetails.OpenForRecRef(RecRef);
                    DocumentAttachmentDetails.RunModal;
                end;
            }

        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetControlAppearance;
    end;

    trigger OnAfterGetRecord()
    begin
        SetControlAppearance;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        SetControlAppearance;
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    begin
        SetControlAppearance;
    end;

    trigger OnOpenPage()
    begin
        SetControlAppearance;
    end;

    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";

        ApprovalsMgmtCust: Codeunit "Approvals Mgmt. Ext";
        HrJobRequirements: Record "Hr Job Requirements";
        HrJobResponsibility: Record "Hr Job Responsibility";
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        JobReqSpecifications: Record "Job Req. Specifications";
        JobRespSpecifications: Record "Job Resp. Specifications";
        PageEditable: Boolean;
         CanCancelApprovalForRecord: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;
        ApprovalsMgmtExt: Codeunit "Approvals Mgmt. Ext";

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
        PageEditable := true;
        if Rec.Status in [Rec.Status::New] then
            PageEditable := true
        else
            PageEditable := false;
            OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RecordId);
        WorkflowWebhookMgt.GetCanRequestAndCanCancel(Rec.RecordId, CanRequestApprovalForFlow, CanCancelApprovalForFlow);
        CanRequestApprovalForFlow := ApprovalsMgmtExt.HasApprovalEntries(Rec.RecordId);
        //       if Rec.Status <> Rec.Status::New then begin
        //     CurrPage.Editable(false);
        // end;
    end;
}

