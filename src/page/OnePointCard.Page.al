page 52203745 "One Point Card"
{
    SourceTable = "One Point Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("One Point"; Rec."One Point")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Created By"; Rec."Created By")
                {
                    Applicationarea = all;
                }
                field("Date Created"; Rec."Date Created")
                {
                    Applicationarea = all;
                }
                field(Description; Rec.Description)
                {
                    Applicationarea = all;
                }
                field("Appraisal Calender"; Rec."Appraisal Calender")
                {
                    Applicationarea = all;
                }
            }
            part("One Point Lines"; "One Point Matrix")
            {
                Caption = 'One Point Lines';
                Editable = false;
                SubPageLink = "No." = FIELD("One Point");
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Assign Employees")
            {
                Image = Add;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Clear(LeaveADjEmployeeLookup);
                    Rec.TestField("Appraisal Calender");
                    AppraisalHeader.Reset();
                    AppraisalHeader.SetRange("One Point Done", false);
                    AppraisalHeader.SetRange("Eligible for one point", true);
                    AppraisalHeader.SetRange("Appraisal Period", Rec."Appraisal Calender");
                    if AppraisalHeader.FindSet then begin
                        LeaveADjEmployeeLookup.SetTableView(AppraisalHeader);
                        LeaveADjEmployeeLookup.LookupMode := true;
                        LeaveADjEmployeeLookup.InitializePaarams(Rec."One Point", 0);
                        LeaveADjEmployeeLookup.RunModal;
                    end;
                end;
            }
            action("Send Approval Request")
            {
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::New);
                    //TESTFIELD("Leave Type");
                    //TESTFIELD(Type);
                    Rec.TestField(Description);
                    //TESTFIELD("No. Of Days");
                    if not Confirm('Are you sure you want to send the document for approval') then
                        exit;

                    if not IanCheckForLines then
                        Error('Nothing to approve');

                    //  IF ApprovalsMgmt.CheckLeaveAdjApprovalPossible(Rec) THEN
                    //   ApprovalsMgmt.OnSendLeaveAdjForApproval(Rec);
                end;
            }
            action("Cancel Approval Request")
            {
                Image = CancelApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::"Pending Approval");

                    if not Confirm('Are you sure you want to cancel Approval Request') then
                        exit;

                    // IF ApprovalsMgmt.CheckLeaveAdjApprovalPossible(Rec) THEN
                    //  ApprovalsMgmt.OnCancelLeaveAdjForRequest(Rec)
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
            action(Execute)
            {
                Image = ExecuteBatch;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to execute one point for the selected employees') then
                        exit;

                    LeaveAdjustmentsLine.Reset();
                    LeaveAdjustmentsLine.SetRange("No.", Rec."One Point");
                    if LeaveAdjustmentsLine.FindFirst() then begin
                        ProgressWindow.Open('Processing for eployee : #1#########');
                        repeat
                            ProgressWindow.Update(1, LeaveAdjustmentsLine."Employee Name");
                            Employee.Get(LeaveAdjustmentsLine."Employee No.");
                            Employee.Grade := LeaveAdjustmentsLine."New Grade";
                            Employee.Pointer := LeaveAdjustmentsLine."New Pointer";
                            Employee."Payroll Scale" := Employee.Grade + '.' + Employee.Pointer;
                            Employee."Payroll Grade" := Employee.Grade + '.' + Employee.Pointer;
                            Employee.Modify(true);

                            SalaryScalePointers.Get(LeaveAdjustmentsLine."New Grade", LeaveAdjustmentsLine."New Pointer");
                            PayrollSalaryCard.Get(LeaveAdjustmentsLine."Employee No.");
                            PayrollSalaryCard."Basic Pay" := SalaryScalePointers."Basic Pay";
                            PayrollSalaryCard.Modify(true);

                            AppraisalHeader.Reset();
                            AppraisalHeader.SetRange("Employee No", LeaveAdjustmentsLine."Employee No.");
                            AppraisalHeader.SetRange("Appraisal Period", Rec."Appraisal Calender");
                            AppraisalHeader.findfirst();
                            AppraisalHeader."One Point Done" := true;
                            AppraisalHeader.Modify(true);

                            Sleep(10);
                        until LeaveAdjustmentsLine.Next = 0;
                        ProgressWindow.Close();
                    end;

                    Rec.Status := Rec.Status::Closed;
                    Rec.Modify(true);
                    Message('successfuly executed');
                    CurrPage.Close;
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        LeaveAdjustmentsLine.Reset();
        LeaveAdjustmentsLine.SetRange("No.", Rec."One Point");
        if LeaveAdjustmentsLine.FindFirst() then begin
            repeat
                LeaveAdjustmentsLine.Validate("Employee No.");
                LeaveAdjustmentsLine.Modify;
            until LeaveAdjustmentsLine.Next = 0;
        end;
    end;

    var
        Text000: Label 'Completed Successfully.';
        Employee: Record Employee;
        LeaveADjEmployeeLookup: Page "One Point Lookup";
        LeaveAdjustmentsLine: Record "One Point Lines";
        Ok: Boolean;
        Window: Dialog;
        LeaveEntries: Record "Leave Ledger Entries";
        LeaveTypes: Record "Leave Types";
        UserSetup: Record "User Setup";
        IanSoftFactory: Codeunit IanSoftFactory;
        LineNo: Integer;
        LeaveSetup: Record "Leave Setup";
        LeaveJournalLine: Record "Leave Journal Line";
        JournalBatch: Code[40];
        JournalTemplate: Code[50];
        LeaveCalendar: Record "Leave Calendar";
        LeaveYearPeriod: Code[30];
        EmployeesHR: Record Employee;
        LeaveEntryType: Option Positive,Negative,Reimbursement,OpeinigBalance;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;
        AppraisalHeader: Record "Appraisal Header";
        ProgressWindow: Dialog;
        PayrollSalaryCard: Record "Payroll Salary Card";
        SalaryScalePointers: Record "Salary Scale Pointers";

    local procedure IanCheckForLines(): Boolean
    begin
        LeaveAdjustmentsLine.Reset();
        LeaveAdjustmentsLine.SetRange("No.", Rec."One Point");
        exit(LeaveAdjustmentsLine.FindFirst);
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

