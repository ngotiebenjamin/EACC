page 52203675 "Leave Application Header"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "leave Application";
    PromotedActionCategories = 'New,Process,Reports,Approve';


    layout
    {
        area(content)
        {
            group(General)
            {
                 field("Reference No.";Rec."Reference No.")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("<Global Dimension 1 Code>"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                    Caption = 'Global Dimension 1 Code';
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Supervisor Code";Rec."Supervisor Code")
                {
                    Applicationarea = all;
                    Caption = 'Supervisor Code';
                }
                field("Supervisor Name"; Rec."Supervisor Name")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("Application No"; Rec."Application No")
                {
                    Applicationarea = all;
                }
                field("Application Date"; Rec."Application Date")
                {
                    Applicationarea = all;
                    Editable = false;
                }
                field("User ID"; Rec."User ID")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Leave Code"; Rec."Leave Code")
                {
                    ApplicationArea = all;
                }
                field("Leave Type Decription"; Rec."Leave Type Decription")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = all;
                }
                field("Days To Go on Leave"; Rec."Days Applied")
                {
                    ApplicationArea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Total No Of Days"; Rec."Total No Of Days")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Leave balance"; Rec."Leave balance")
                {
                    ApplicationArea = all;
                }
                field("Half Day on Start Date"; Rec."Half Day on Start Date")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field("Half Day on End Date"; Rec."Half Day on End Date")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field(Holidays; Rec.Holidays)
                {
                    ApplicationArea = all;
                }
                field("Weekend Days"; Rec."Weekend Days")
                {
                    ApplicationArea = all;
                }
                field(Days; Rec.Days)
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field("Balance After"; Rec."Balance After")
                {
                    ApplicationArea = all;
                }
                field("Return Date"; Rec."Return Date")
                {
                    ApplicationArea = all;
                    Visible = false;
                }
                field("Reporting Date"; Rec."Reporting Date")
                {
                    ApplicationArea = all;
                }
                field(Comments; Rec.Comments)
                {
                    ApplicationArea = all;
                }
                field(Reliever; Rec.Reliever)
                {
                    ApplicationArea = all;
                    trigger OnDrillDown()
                    var
                    Emp: Record Employee;
                    LeaveEmp:  Record Employee;
                    begin
                        LeaveEmp.Get(Rec."Employee No");
                        if LeaveEmp."Global Dimension 2 Code" <> '' then begin
                            Emp.Reset();
                            Emp.SetRange("Global Dimension 2 Code", LeaveEmp."Global Dimension 2 Code");
                            if PAGE.RunModal(Page::"Employee List All", Emp) = ACTION::LookupOK then begin
                                Rec.Validate(Reliever, Emp."No.");
                            end;
                        end
                        else begin
                            Emp.Reset();
                            if PAGE.RunModal(Page::"Employee List All", Emp) = ACTION::LookupOK then begin
                                Rec.Validate(Reliever, Emp."No.");
                            end;
                        end;
                    end;
                }
                field("Reliever Name"; Rec."Reliever Name")
                {
                    ApplicationArea = all;
                }
                field("Appointment Date"; Rec."Appointment Date")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Phone No."; Rec."Phone No.")
                {
                    ApplicationArea = all;
                }
                field("E-Mail Address"; Rec."E-Mail Address")
                {
                    ApplicationArea = all;
                }
                field(Grade; Rec.Grade)
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = all;
                }
                field("Approval Entries"; Rec."Approval Entries")
                {
                    ApplicationArea = all;
                    Editable = false;
                }
                field("Leave Allowance"; Rec."Leave Allowance")
                {
                    ApplicationArea = all;
                }
                field("Rejection Comments"; Rec."Rejection Comments")
                {
                    ApplicationArea = all;
                }
            }
            part("Handover Notes"; "Handover Notes")
            {
                ApplicationArea = All;
                SubPageLink = "Leave Application No." = FIELD("Application No"),
                              "Employee No." = FIELD("Employee No");
            }
        }
        area(factboxes)
        {
            part(Control30; "Leave Statistics Factbox")
            {
                SubPageLink = "No." = FIELD("Employee No");
            }
               part("Attached Documents"; "Document Attachment Factbox")
            {
                ApplicationArea = All;
                SubPageLink = "Table ID" = CONST(Database::"leave Application"),
                "Document Type" = const("Leave Application"),
                              "No." = FIELD("Application No");
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = true;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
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
                Visible = IanControlSendApprovalActionVisibility;

                trigger OnAction()
                begin

                    Rec.TestField(Status, Rec.Status::New);
                    Rec.TestField(Posted, false);
                    Rec.TestField(Comments);
                    Rec.TestField("Phone No.");
                    Rec.TestField(Reliever);
                    Rec.TestField("E-Mail Address");
                    LeaveTypes.Reset();
                    LeaveTypes.SetRange("Unlimited Days", true);
                    LeaveTypes.SetRange(Code, Rec."Leave Code");
                    if not LeaveTypes.FindFirst() then begin
                        Rec.TestField("Start Date");
                        Rec.TestField("End Date");
                    end;
                    Rec.TestField("Leave Code");
                    Rec.TestField(Reliever);

                    if not Confirm('Are you sure you want to send leave application for approval?') then
                        exit;

                    if ApprovalsMgmt.CheckLeaveAppApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmt.OnSendLeaveAppForApproval(Rec);
                end;
            }
            action("Cancel Approval Request")
            {
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = IanControlCancelApprovalActionVisibility;

                trigger OnAction()
                begin

                    Rec.TestField(Status, Rec.Status::"Pending Approval");
                    Rec.TestField(Posted, false);

                    if not Confirm('Are you sure you want to cancel Approval request?') then
                        exit;

                    if ApprovalsMgmt.CheckLeaveAppApprovalsWorkflowEnabled(Rec) then
                        ApprovalsMgmt.OnCancelLeaveAppApprovalRequest(Rec);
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
                PromotedCategory = Category9;
                Visible = false;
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

    trigger OnAfterGetRecord()
    begin
        IanControlAppearance();
        /*IF Status IN [Status::New] THEN
          BEGIN
            LeaveCalendar.Reset();
            LeaveCalendar.SETRANGE("Current Leave Calendar",TRUE);
            IF LeaveCalendar.FindFirst() then
              VALIDATE("Leave Calender Code",LeaveCalendar."Calendar Code");
            IF ("Leave Code"<>'') AND ("Employee No"<>'') THEN
              VALIDATE("Leave Code");
          END;*/

    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Nature of Application" := Rec."Nature of Application"::"Leave Appliction";
    end;

    trigger OnOpenPage()
    begin
        IanControlAppearance();
    end;

    var
        Employee: Record Employee;
        DocumentType: Option " ","Purchase Requisition","Transfer Order",Imprest,Surrender,"Fleet Request","Payment Voucher","Bank Transfer",SAF,"Service Order",GRV,GIV,Appraisal,Leave,Safari,"Store Requisition",Claim,GRN;
        LeaveTypes: Record "Leave Types";
        LeaveEntries: Record "Leave Ledger Entries";
        LineNO: Integer;
        ApprovalsMgmt: Codeunit "Approvals Mgmt. Ext";
        ApprovalsMgmtMsc: Codeunit "Approvals Mgmt.";
        ApprovalLevelEditable: Boolean;
        IanControlCancelApprovalActionVisibility: Boolean;
        IanControlSendApprovalActionVisibility: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        CanCancelApprovalForRecord: Boolean;
        IanSoftFactory: Codeunit IanSoftFactory;
        IsPageEditable: Boolean;
        LeaveCalendar: Record "Leave Calendar";

    local procedure IanControlAppearance()
    begin
        ApprovalLevelEditable := true;
        IanControlCancelApprovalActionVisibility := false;
        IanControlSendApprovalActionVisibility := false;
        if not (Rec.Status in [Rec.Status::New]) then begin
            ApprovalLevelEditable := false;
            IanControlSendApprovalActionVisibility := false;
        end;

        if Rec.Status in [Rec.Status::New] then begin
            IanControlSendApprovalActionVisibility := true;
            IanControlCancelApprovalActionVisibility := false;
        end;

        if Rec.Status in [Rec.Status::"Pending Approval"] then begin
            IanControlSendApprovalActionVisibility := false;
            IanControlCancelApprovalActionVisibility := true;
        end;

        if IanSoftFactory.IanIsWebServiceUser(UserId) then
            IsPageEditable := true
        else
            IsPageEditable := false;

        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmtMsc.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmtMsc.HasOpenApprovalEntries(Rec.RecordId);
        CanCancelApprovalForRecord := ApprovalsMgmtMsc.CanCancelApprovalForRecord(Rec.RecordId);
        if Rec.Status <> Rec.Status::New then
            CurrPage.Editable(false);
    end;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        WorkflowWebhookMgt: Codeunit "Workflow Webhook Management";
    begin
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(Rec.RecordId);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(Rec.RecordId);
    end;
}

