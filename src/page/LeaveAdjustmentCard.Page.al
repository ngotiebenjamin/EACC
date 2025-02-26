page 52203672 "Leave Adjustment Card"
{
    SourceTable = "Leave Adjustment Header";
    ApplicationArea = all;
    UsageCategory = Documents;
    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Leave Adjustments No."; Rec."Leave Adjustments No.")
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
                field(Description; Rec.Description)
                {
                    Applicationarea = all;
                }
                field("Job Group"; Rec."Job Group")
                {
                    Applicationarea = all;
                }
                field("No. Of Days"; Rec."No. Of Days")
                {
                    Applicationarea = all;
                }
                field("Leave Type"; Rec."Leave Type")
                {
                    Applicationarea = all;
                }
                field("Leave Type Name"; Rec."Leave Type Name")
                {
                    Applicationarea = all;
                }
            }
            part("Leave Adjustments"; "Leave Adjustment Matrix")
            {
                ApplicationArea = all;
                Caption = 'Leave Adjustments';
                SubPageLink = "No." = FIELD("Leave Adjustments No.");
            }
            group(Audit)
            {
                Caption = 'Audit';
                field("Created By"; Rec."Created By")
                {
                    Applicationarea = all;
                }
                field("Date Created"; Rec."Date Created")
                {
                    Applicationarea = all;
                }
                field("Last Date Modified"; Rec."Last Date Modified")
                {
                    Applicationarea = all;
                }
                field("Last Modified By"; Rec."Last Modified By")
                {
                    Applicationarea = all;
                }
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
                    Rec.TestField("Leave Type");
                    Employee.Reset();
                    LeaveTypes.Get(Rec."Leave Type");
                    if LeaveTypes.Gender <> LeaveTypes.Gender::" " then begin
                        Message('%1', LeaveTypes.Gender);
                        if LeaveTypes.Gender = LeaveTypes.Gender::Male then
                            Employee.SetRange(Gender, Employee.Gender::Male)
                        else
                            Employee.SetRange(Gender, Employee.Gender::Female);
                    end;
                    Employee.SetRange("employee status", Employee."employee status"::Active);
                    if Employee.FindSet then begin
                        LeaveADjEmployeeLookup.SetTableView(Employee);
                        LeaveADjEmployeeLookup.LookupMode := true;
                        LeaveADjEmployeeLookup.InitializePaarams(Rec."Leave Adjustments No.", Rec."No. Of Days");
                        LeaveADjEmployeeLookup.RunModal;
                    end;
                end;
            }
            action(Post)
            {
                Image = AdjustEntries;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    EntryNo: Integer;
                begin
                    //TESTFIELD(Status,Status::Approved);
                    if LeaveEntries.FindLast then
                        EntryNo := LeaveEntries."Entry No." + 1
                    else
                        EntryNo := 1;
                    Rec.TestField("Leave Type");
                    LeaveTypes.Get(Rec."Leave Type");

                    LeaveSetup.Get;
                    JournalBatch := LeaveSetup."Leave Journal Batch";
                    JournalTemplate := LeaveSetup."Leave Journal Template";
                    LeaveCalendar.Reset();
                    LeaveCalendar.SetRange("Current Leave Calendar", true);
                    if LeaveCalendar.FindFirst() then
                        LeaveYearPeriod := LeaveCalendar."Calendar Code"
                    else
                        Error('No current leave year was found');

                    IanSoftFactory.IanCreateLeaveJournalBatch(JournalTemplate, JournalBatch);
                    IanSoftFactory.IanDeleteLeaveJournalLines(JournalTemplate, JournalBatch);


                    if Rec.Type in [Rec.Type::Negative] then
                        LeaveEntryType := LeaveEntryType::Negative
                    else
                        LeaveEntryType := LeaveEntryType::Positive;

                    LeaveAdjustmentsLine.Reset();
                    LeaveAdjustmentsLine.SetRange("No.", Rec."Leave Adjustments No.");
                    if LeaveAdjustmentsLine.FindFirst() then begin
                        repeat
                            LineNo := LineNo + 1;
                            IanSoftFactory.IanBuildLeaveJournal(JournalTemplate, JournalBatch, LineNo, LeaveYearPeriod, LeaveAdjustmentsLine."Employee No.",
                                                                Today, LeaveEntryType, Rec."Leave Adjustments No.", LeaveAdjustmentsLine."Adjustment Days",
                                                                Rec.Description, EmployeesHR."Global Dimension 1 Code", EmployeesHR."Global Dimension 2 Code",
                                                                Rec."Leave Type", 0D, 0D, Rec."Leave Adjustments No.");
                        until LeaveAdjustmentsLine.Next = 0;
                    end;

                    IanSoftFactory.IanPostLeaveJournalLines(JournalTemplate, JournalBatch);

                    LeaveEntries.Reset();
                    LeaveEntries.SetRange("Document No.", Rec."Leave Adjustments No.");
                    if LeaveEntries.FindFirst() then begin
                        Rec.Status := Rec.Status::Closed;
                        if Rec.Modify then
                            Message('Successfully posted');
                    end;
                end;
            }
            action("Send Approval Request")
            {
                Image = SendApprovalRequest;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = false;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::New);
                    Rec.TestField("Leave Type");
                    //TESTFIELD(Type);
                    Rec.TestField(Description);
                    Rec.TestField("No. Of Days");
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
                Visible = false;

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::"Pending Approval");
                    Rec.TestField("Leave Type");
                    Rec.TestField(Type);
                    Rec.TestField(Description);
                    Rec.TestField("No. Of Days");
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
                Visible = false;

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
                Visible = false;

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
                Visible = false;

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
                Visible = false;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                begin
                    ApprovalsMgmt.GetApprovalComment(Rec);
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        LeaveAdjustmentsLine.Reset();
        LeaveAdjustmentsLine.SetRange("No.", Rec."Leave Adjustments No.");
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
        LeaveADjEmployeeLookup: Page "Leave Adj. Employee Lookup";
        LeaveAdjustmentsLine: Record "Leave Adjustment Line";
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

    local procedure IanCheckForLines(): Boolean
    begin
        LeaveAdjustmentsLine.Reset();
        LeaveAdjustmentsLine.SetRange("No.", Rec."Leave Adjustments No.");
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

