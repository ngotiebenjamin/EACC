page 52203593 "Hr Job Requisition Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Job Requisition";
    PromotedActionCategories = 'New,Process,Report,Approve,History';

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Requisition No"; Rec."Requisition No")
                {
                    Applicationarea = all;
                }
                field("Advert No.";Rec."Advert No.")
                {
                    Applicationarea = all;
                }
                field("Reference No";Rec."Reference No")
                {
                    Applicationarea = all;
                }
                field("Job Id"; Rec."Job Id")
                {
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Editable = false;
                }
                field(Position;Rec.Position)
                {
                    Applicationarea = all;
                }
                field("Role Description"; Rec."Role Description")
                {
                    Applicationarea = all;
                    MultiLine =true;
                }
                 field("Reasons For Requisition"; Rec."Reasons For Requisition")
                {
                    Applicationarea = all;
                }
                field("Occupied Position"; Rec."Occupied Position")
                {
                    Editable = false;
                }
                field(Vacancies; Rec.Vacancies)
                {
                    Applicationarea = all;
                }
                field("No Posts"; Rec."No Posts")
                {
                    Applicationarea = all;
                }
                field("Requisition Type"; Rec."Requisition Type")
                {
                    Applicationarea = all;
                }
                field("Employment Category";Rec."Employment Category")
                {
                    Applicationarea = all;
                }
                field("Employment Type"; Rec."Employment Type")
                {
                    Applicationarea = all;
                }
               
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field(Type; Rec.Type)
                {
                    Applicationarea = all;
                }
                field("Previous Requisition"; Rec."Previous Requisition")
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field(Closed; Rec.Closed)
                {
                    Applicationarea = all;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("Requisition Days";Rec."Requisition Days")
                {
                    Applicationarea = all;
                    
                }
                field("Requisition Period"; Rec."Requisition Period")
                {
                    Visible =false;
                    Applicationarea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    Applicationarea = all;
                }
                field("Closing Time"; Rec."Closing Time")
                {
                    Applicationarea = all;
                }
                field("Reporting Date"; Rec."Reporting Date")
                {
                    Applicationarea = all;
                }
                field("Probation Period"; Rec."Probation Period")
                {
                    Applicationarea = all;
                }
                field("Contract Period"; Rec."Contract Period")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                }
                 field("Program Name"; Rec."Division Name")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Applicationarea = all;
                }
                field("Department Name"; Rec."Department Name")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field(Location; Rec.Location)
                {
                    Applicationarea = all;
                }
                field("Contract Type"; Rec."Contract Type")
                {
                    Applicationarea = all;
                }
                field("Rejection Comments"; Rec."Rejection Comments")
                {
                    Applicationarea = all;
                }
                field("Is Replacement"; Rec."Is Replacement")
                {
                    Applicationarea = all;
                }
                field("Replaced Employee"; Rec."Replaced Employee")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Location Name"; Rec."Location Name")
                {
                    Visible = false;
                }
                
                field("Employee No"; Rec."Employee No")
                {
                    // Visible = false;
                    Applicationarea = all;
                }
                field("Qualification Description"; Rec."Qualification Description")
                {
                    Applicationarea = all;
                }
                field("Requisition Details"; Rec."Requisition Details")
                {
                    ColumnSpan = 4;
                    MultiLine = true;
                    RowSpan = 5;
                }
                field("Sitting Location"; Rec."Sitting Location")
                {
                    Applicationarea = all;
                    Visible = false;
                }
                field(Grade; Rec.Grade)
                {
                    
                }
                field(Pointer; Rec.Pointer)
                {
                    TableRelation = "Salary Scale Pointers";
                }
                field("Approval Entries"; Rec."Approval Entries")
                {
                    Applicationarea = all;
                }
                field("Created By"; Rec."Created By")
                {
                    Applicationarea = all;
                }
                field("Requisition Est. Cost Per Post";Rec."Requisition Est. Cost Per Post")
                {
                    Applicationarea = all;
                }
                field("Requisition Est. Cost"; Rec."Requisition Est. Cost")
                {
                    Applicationarea = all;
                }

            }
            part(Hr_job_requirements; "Requisition Job Requirements")
            {
                ApplicationArea = all;
               // Editable = false;
                SubPageLink = "Requisition No." =field("Requisition No"),"Job ID" = FIELD("Job Id");
            }
            part(Hr_Job_Responsibilities; "Requisition Responsibilities")
            {
                ApplicationArea = all;
                SubPageLink ="Requisition No" =field("Requisition No"),"Job ID" = FIELD("Job Id");
            }
            part("Requisition Required Documents"; "Requisition Required Documents")
            {
                ApplicationArea = all;
                SubPageLink = "Requisition No." = FIELD("Requisition No");
            }
            part(Requisition_Grants; "Requisition Grants")
            {
                Visible = false;
                ApplicationArea = all;
                SubPageLink = "Requisition No" = FIELD("Requisition No");
            }
            part("Req Sychometric Questions"; "Req Sychometric Questions")
            {
                Caption = 'Sychometric Questions';
                ApplicationArea = all;
                SubPageLink = "Requisition No." = FIELD("Requisition No");
            }
            part(Qualification_Criteria; "Qualification Criteria")
            {
                ApplicationArea = all;
                SubPageLink = "Requisition No" = FIELD("Requisition No");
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

                    Rec.TestField(Status, Rec.Status::New);
                    Rec.TestField("No Posts");
                    if not Confirm('Are you sure you want to send job requisition for approval') then
                        exit;

                    if ApprovalsMgmtCust.CheckJobRequisitionApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmtCust.OnSendJobRequisitionForApproval(Rec);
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
                    if not Confirm('Are you sure you want to cancel approval request for job requisition ') then
                        exit;

                    if ApprovalsMgmtCust.CheckJobRequisitionApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmtCust.OnCancelJobRequisitionApprovalRequest(Rec);
                end;
            }
            action("Approval-Entries")
            {
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                Caption = 'Approval Entries';
                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    ApprovalsMgmt.OpenApprovalEntriesPage(Rec.RecordId);
                end;
            }
            action("Get Qualified Applicants")
            {
                Image = GetEntries;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible =  Rec.Status = Rec.Status::Advertised;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to get qualified employee for requisition no. ' + Format(Rec."Requisition No") + ' ?') then
                        exit;

                    JobAplicationManagement.IanOnGetQualifiedApplicants(Rec);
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
                    ApprovalsMgmt.RejectRecordApprovalRequest(rec.RecordId);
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
            action("Close Job Requisition")
            {
                Image = Close;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = Rec.Status = Rec.Status::Advertised;
                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to close the job requisition?') then
                        exit;

                    Rec.Closed := true;
                    if Rec.Modify then
                        Message('Successfully closed');
                end;
            }
            action("Notify Employees")
            {
                Image = Email;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('This will send email to all staff, do you wish to proceed?') then
                        exit;

                    Employee.Reset();
                    Employee.SetFilter("Employee Status", '=%1|=%2', Employee."Employee Status"::Active, Employee."Employee Status"::OnLeave);
                    Employee.SetFilter("E-Mail", '<>%1', '');
                    if Employee.FindSet then begin
                        repeat
                            Subject := 'Job Vacancy';
                            Body := 'Hello ' + Format(Employee."Full Name") +
                                  '<br> Hope this mail finds you well; ' +
                                  '<br>This is to inform you that we have a job opening in the organisation ' +
                                  '<br> The job position is ' + Rec."Job Description" +
                                  '<br>Log in to job application portal and apply' +
                                  '<br>This is a system generated email , do not reply to it.' +
                                  '<br>Regards';
                            Recepient.Add(Employee."E-Mail");
                            IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                        until Employee.Next = 0;
                    end;
                end;
            }
            action("Requisition Summary")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = Report;
                PromotedIsBig = true;

                trigger OnAction()
                var
                JobRequisition: Record "Job Requisition";
                begin
                    JobRequisition.Reset();
                    JobRequisition.SetRange("Requisition No", Rec."Requisition No");
                    if JobRequisition.FindFirst() then begin
                        REPORT.Run(Report::"Job Requisition Summary", true, false, JobRequisition);
                    end else
                        Message('No Job Requisition Found');
                end;
            }
            action(Advertise)
            {
                Image = AddContacts;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = Rec.Status = Rec.Status::Approved;
                trigger OnAction()
                var
                JobRequisition: Record "Job Requisition";
                begin
                    Rec.TestField(Status, Rec.Status::Approved);
                    JobRequisition.Reset();
                    JobRequisition.SetRange("Requisition No", Rec."Requisition No");
                    if JobRequisition.FindFirst() then
                        REPORT.Run(Report::"Job Requisition Summary", true, false, JobRequisition);
                    if not Confirm('Are you sure you want to advertise?') then
                        exit;

                    rec.Status := rec.Status::Advertised;
                    rec."Date Advertised" := WorkDate();
                    if Rec.Modify then
                        Message('Done');
                    CurrPage.Close();
                end;
            }
            action("Mark As Non Responsive")
            {
                Image = Close;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = Rec.Status = Rec.Status::Advertised;
                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to close the job requisition?') then
                        exit;

                    Rec.Status := Rec.Status::"Non Responsive";
                    if Rec.Modify then
                        Message('Successfully Marked');
                end;
            }
            action("Print Out")
            {
                Image = "Report";
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::Approved);
                    HRJobs.Reset();
                    HRJobs.SetRange("Job ID", Rec."Job Id");
                    if HRJobs.FindFirst() then
                        REPORT.Run(Report::"Job Description", true, false, HRJobs);
                end;
            }
            group("History")
            {
                Visible = HistoryVisible;
                action("Shortlisting Committee")
                {
                    ApplicationArea = all;
                    Caption = 'Shortlisting Committee';
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Shortlisting Commitee";
                    RunPageLink = "Requisition No" = field("Requisition No");
                }
                action("Job Applications")
                {
                    ApplicationArea = all;
                    Caption = 'Job Applications';
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Job Application List";
                    RunPageLink = "Requisition No" = field("Requisition No");
                }
                action("Long Listed Applicants")
                {
                    ApplicationArea = all;
                    Caption = 'Long Listed Applicants';
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Long List Job Applicants";
                    RunPageLink = "Requisition No" = field("Requisition No");
                }
                action("Unsuccessful Applicants")
                {
                    ApplicationArea = all;
                    Caption = 'Unsuccessful Job Applicants';
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Unsuccessful Job Applicants";
                    RunPageLink = "Requisition No" = field("Requisition No");
                }
                action("Shortlisted Applicants")
                {
                    ApplicationArea = all;
                    Caption = 'Shortlisted Applicants';
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "ShortListed Job Applicants";
                    RunPageLink = "Requisition No" = field("Requisition No");
                }
                action("Interview List")
                {
                    ApplicationArea = all;
                    Caption = 'Interview List';
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Interview List";
                    RunPageLink = "Requisition No" = field("Requisition No");
                }
                action("Interviewing Commitee")
                {
                    ApplicationArea = all;
                    Caption = 'Interviewing Commitee';
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Interviewing Commitee";
                    RunPageLink = "Requisition No" = field("Requisition No");
                }
                action("Applicants Invited for Interview")
                {
                    ApplicationArea = all;
                    Caption = 'Applicants Invited for Interview';
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Aplcts Invited For Interview";
                    RunPageLink = "Requisition No" = field("Requisition No");
                }
                action("Applicants Sent Regret Letter")
                {
                    ApplicationArea = all;
                    Caption = 'Applicants Sent Regret Letter';
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Applicants Sent Regret Letter";
                    RunPageLink = "Requisition No" = field("Requisition No");
                }
                action("Applicants Offer Regret Letter")
                {
                    ApplicationArea = all;
                    Caption = 'Applicants Offer Letter';
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Applicants Sent Offer Letter";
                    RunPageLink = "Requisition No" = field("Requisition No");
                }
                action("Applicants Reserved")
                {
                    ApplicationArea = all;
                    Caption = 'Applicants Reserved';
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Reserved Applicants";
                    RunPageLink = "Requisition No" = field("Requisition No");
                }
                action("Job Applicants Employeed")
                {
                    ApplicationArea = all;
                    Caption = 'Job Applicants Employeed';
                    Image = Item;
                    Promoted = true;
                    PromotedCategory = Category5;
                    RunObject = Page "Employed Job Applicants";
                    RunPageLink = "Requisition No" = field("Requisition No");
                }
                action(Advert)
                {
                    ApplicationArea = all;
                    Caption = 'Job Advert';
                   Promoted = true;
                   PromotedCategory = Report;
                    trigger OnAction()
                    var
                    Advert: Record "Job Advert";
                    begin
                        Advert.Reset();
                        Advert.SetRange("Advert No.", Rec."Advert No.");
                        if Advert.FindFirst() then begin
                            REPORT.Run(Report::"Job Advert", true, false, Advert);
                        end else
                            Message('No Job Advert Found');
                    end;
                }
            }
        }
    }
    trigger OnOpenPage()
    begin
        SetControlAppearance();
    end;

    trigger OnAfterGetRecord()
    begin
        SetControlAppearance();
    end;
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";

        ApprovalsMgmtCust: Codeunit "Approvals Mgmt. Ext";
        JobAplicationManagement: Codeunit "Job Application Management";
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        Employee: Record Employee;
        SenderName: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderAddress: Text;
        HRJobs: Record "HR Jobs";
        Text00001: Label '';
        HistoryVisible: Boolean;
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
        HistoryVisible := false;
        if (Rec.Status = Rec.Status::Advertised) or (Rec.Status = Rec.Status::Approved) then
            HistoryVisible := true;
                    if Rec.Status <> Rec.Status::New then begin
            CurrPage.Editable(false);
        end;
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
        CanCancelApprovalForRecord := ApprovalsMgmt.CanCancelApprovalForRecord(Rec.RecordId);
        WorkflowWebhookMgt.GetCanRequestAndCanCancel(Rec.RecordId, CanRequestApprovalForFlow, CanCancelApprovalForFlow);
        CanRequestApprovalForFlow :=  ApprovalsMgmtExt.HasApprovalEntries(Rec.RecordId);
    end;
}

