page 52203705 "Medical Adjustment Card"
{
    SourceTable = "Medical Adjustment Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Medical Adjustments No."; Rec."Medical Adjustments No.")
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
                field(Amount; Rec.Amount)
                {
                    Applicationarea = all;
                }
                field("Medical Type"; Rec."Medical Type")
                {
                    Applicationarea = all;
                }
                field("Medical Type Name"; Rec."Medical Type Name")
                {
                    Applicationarea = all;
                }
            }
            part("Leave Adjustments"; "Medical Adjustment Matrix")
            {
                Caption = 'Medical Adjustments';
                SubPageLink = "No." = FIELD("Medical Adjustments No.");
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
                    Rec.TestField("Medical Type");
                    Employee.Reset();
                    LeaveTypes.Get(Rec."Medical Type");

                    Employee.SetRange(Status, Employee.Status::Active);
                    if Employee.FindSet then begin
                        LeaveADjEmployeeLookup.SetTableView(Employee);
                        LeaveADjEmployeeLookup.LookupMode := true;
                        LeaveADjEmployeeLookup.InitializePaarams(Rec."Medical Adjustments No.", Rec.Amount);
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
                    Rec.TestField("Medical Type");
                    LeaveTypes.Get(Rec."Medical Type");

                    LeaveSetup.Get;
                    JournalBatch := LeaveSetup."Leave Journal Batch";
                    JournalTemplate := LeaveSetup."Leave Journal Template";
                    LeaveCalendar.Reset();
                    LeaveCalendar.SetRange("Current Leave Calendar", true);
                    if LeaveCalendar.FindFirst() then
                        LeaveYearPeriod := LeaveCalendar."Calendar Code"
                    else
                        Error('No current medical year was found');

                    IanSoftFactory.IanCreateMedicalJournalBatch(JournalTemplate, JournalBatch);
                    IanSoftFactory.IanDeleteMedicalJournalLines(JournalTemplate, JournalBatch);


                    if Rec.Type in [Rec.Type::Negative] then
                        LeaveEntryType := LeaveEntryType::Negative;
                    if Rec.Type in [Rec.Type::Positive] then
                        LeaveEntryType := LeaveEntryType::Positive;
                    if Rec.Type in [Rec.Type::"Opening Balance"] then
                        LeaveEntryType := LeaveEntryType::OpeinigBalance;

                    LeaveAdjustmentsLine.Reset();
                    LeaveAdjustmentsLine.SetRange("No.", Rec."Medical Adjustments No.");
                    if LeaveAdjustmentsLine.FindFirst() then begin
                        repeat
                            LineNo := LineNo + 1;
                            IanSoftFactory.IanBuildMedicalJournal(JournalTemplate, JournalBatch, LineNo, LeaveYearPeriod, LeaveAdjustmentsLine."Employee No.",
                                                                Today, LeaveEntryType, Rec."Medical Adjustments No.", LeaveAdjustmentsLine.Amount,
                                                                Rec.Description, EmployeesHR."Global Dimension 1 Code", EmployeesHR."Global Dimension 2 Code",
                                                                Rec."Medical Type", 0D, 0D, Rec."Medical Adjustments No.");
                        until LeaveAdjustmentsLine.Next = 0;
                    end;

                    IanSoftFactory.IanPostMedicalJournalLines(JournalTemplate, JournalBatch);

                    LeaveEntries.Reset();
                    LeaveEntries.SetRange("Document No.", Rec."Medical Adjustments No.");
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

                trigger OnAction()
                begin
                    Rec.TestField(Status, Rec.Status::New);
                    Rec.TestField("Medical Type");
                    //TESTFIELD(Type);
                    Rec.TestField(Description);
                    Rec.TestField(Amount);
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
                    Rec.TestField("Medical Type");
                    Rec.TestField(Type);
                    Rec.TestField(Description);
                    Rec.TestField(Amount);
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
        }
    }

    trigger OnOpenPage()
    begin
        LeaveAdjustmentsLine.Reset();
        LeaveAdjustmentsLine.SetRange("No.", Rec."Medical Adjustments No.");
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
        LeaveADjEmployeeLookup: Page "Medical Adj. Employee Lookup";
        LeaveAdjustmentsLine: Record "Medical Adjustment Line";
        Ok: Boolean;
        Window: Dialog;
        LeaveEntries: Record "Medical Ledger Entries";
        LeaveTypes: Record "Medical Cover Types";
        UserSetup: Record "User Setup";
        IanSoftFactory: Codeunit IanSoftFactory;
        LineNo: Integer;
        LeaveSetup: Record "Medical Cover Setup";
        LeaveJournalLine: Record "Medical Journal Line";
        JournalBatch: Code[40];
        JournalTemplate: Code[50];
        LeaveCalendar: Record "Medical Calendar";
        LeaveYearPeriod: Code[30];
        EmployeesHR: Record Employee;
        LeaveEntryType: Option Positive,Negative,Reimbursement,OpeinigBalance;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExist: Boolean;
        OpenApprovalEntriesExistForCurrUser: Boolean;

    local procedure IanCheckForLines(): Boolean
    begin
        LeaveAdjustmentsLine.Reset();
        LeaveAdjustmentsLine.SetRange("No.", Rec."Medical Adjustments No.");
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

