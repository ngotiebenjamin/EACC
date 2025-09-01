codeunit 52203472 IanSoftFactory
{
    Permissions = tabledata "Approval Entry" = rmid;

    trigger OnRun()
    begin
        //IanSendEmailWithoutAttachement('','','qwipngetich@gmail.com','Test','Test');
    end;

    var
        GlSetUp: Record "General Ledger Setup";
        GenPostingSetup: Record "General Posting Setup";
        GenProdGroup: Record "Gen. Product Posting Group";
     [Scope('Cloud')]
    procedure FnCreateGnlJournalLine(TemplateName: Text; BatchName: Text; DocumentNo: Code[30]; LineNo: Integer; AccountType: Enum "Gen. Journal Account Type"; AccountNo: Code[50]; TransactionDate: Date; TransactionAmount: Decimal; Dimension1: Code[40]; Dimension2: Code[40]; ExternalDocumentNo: Code[50]; TransactionDescription: Text; PaymentMethod: Code[50]; Currency: Code[10]; AppliesToDocType: Enum "Gen. Journal Document Type"; AppliesToDocNo: Code[50]; CurrencyFactor: Decimal; SourceNo: Code[100])
    var
        GenJournalLine: Record "Gen. Journal Line";
        Employee: Record Employee;
    begin
        GenJournalLine.INIT;
        GenJournalLine."Journal Template Name" := TemplateName;
        GenJournalLine."Journal Batch Name" := BatchName;
        GenJournalLine."Document No." := DocumentNo;
        GenJournalLine."Line No." := LineNo;
        GenJournalLine."Account Type" := AccountType;
        GenJournalLine."Account No." := AccountNo;
        GenJournalLine.VALIDATE(GenJournalLine."Account No.");
        GenJournalLine."Posting Date" := TransactionDate;
        GenJournalLine."Currency Code" := Currency;
        GenJournalLine."Currency Factor" := CurrencyFactor;
        GenJournalLine.VALIDATE(GenJournalLine."Currency Code");
        GenJournalLine.Description := COPYSTR(TransactionDescription, 1, 50);
        GenJournalLine.Amount := TransactionAmount;
        GenJournalLine.VALIDATE(Amount);
        GenJournalLine."External Document No." := ExternalDocumentNo;
        GenJournalLine.VALIDATE(GenJournalLine.Amount);
        GenJournalLine."Applies-to Doc. Type" := AppliesToDocType;
        GenJournalLine."Applies-to Doc. No." := AppliesToDocNo;
        GenJournalLine."Payment Method Code" := PaymentMethod;
        GenJournalLine."Source No." := SourceNo;
        if Employee.GET(SourceNo) then
            GenJournalLine."Source Type" := GenJournalLine."Source Type"::Employee;
        GenJournalLine."Shortcut Dimension 1 Code" := Dimension1;
        GenJournalLine."Shortcut Dimension 2 Code" := Dimension2;
        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
        if GenJournalLine.Amount <> 0 then
            GenJournalLine.INSERT;
    end;

    [Scope('Cloud')]
    procedure FnCreateGnlJournalLineBalanced(TemplateName: Text; BatchName: Text; DocumentNo: Code[30]; LineNo: Integer; AccountType: Enum "Gen. Journal Account Type"; AccountNo: Code[50]; TransactionDate: Date; TransactionDescription: Text; BalancingAccountType: Enum "Gen. Journal Account Type"; BalancingAccountNo: Code[50]; TransactionAmount: Decimal; Dimension1: Code[40]; Dimension2: Code[40]; ExtDocNo: Code[20]; AppliesToDocType: Enum "Gen. Journal Document Type"; AppliesToDocNo: Code[50]; CurrencyFactor: Decimal; SourceNo: Code[100])
    var
        GenJournalLine: Record "Gen. Journal Line";
        Employee: Record Employee;
    begin
        GenJournalLine.INIT;
        GenJournalLine."Journal Template Name" := TemplateName;
        GenJournalLine."Journal Batch Name" := BatchName;
        GenJournalLine."Document No." := DocumentNo;
        GenJournalLine."Line No." := LineNo;
        GenJournalLine."Account Type" := AccountType;
        GenJournalLine."Account No." := AccountNo;
        GenJournalLine.VALIDATE(GenJournalLine."Account No.");
        GenJournalLine."Posting Date" := TransactionDate;
        GenJournalLine.Description := TransactionDescription;
        GenJournalLine."Currency Factor" := CurrencyFactor;
        GenJournalLine.Amount := TransactionAmount;
        GenJournalLine.VALIDATE(GenJournalLine.Amount);
        GenJournalLine."Bal. Account Type" := BalancingAccountType;
        GenJournalLine."Bal. Account No." := BalancingAccountNo;
        GenJournalLine."External Document No." := ExtDocNo;
        GenJournalLine.VALIDATE(GenJournalLine."Bal. Account No.");
        GenJournalLine."Shortcut Dimension 1 Code" := Dimension1;
        GenJournalLine."Shortcut Dimension 2 Code" := Dimension2;
        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine.VALIDATE(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine."Applies-to Doc. Type" := AppliesToDocType;
        GenJournalLine."Applies-to Doc. No." := AppliesToDocNo;
        GenJournalLine."Source No." := SourceNo;
        if Employee.GET(SourceNo) then
            GenJournalLine."Source Type" := GenJournalLine."Source Type"::Employee;
        if GenJournalLine.Amount <> 0 then
            GenJournalLine.INSERT;
    end;

    [Scope('Cloud')]
    procedure IanDeleteGeneralJournalLines(JournalTemplate: Code[20]; JournalBatch: Code[20])
    var
        GenJournalLine: Record "Gen. Journal Line";
    begin

        GenJournalLine.RESET;
        GenJournalLine.SETRANGE("Journal Template Name", JournalTemplate);
        GenJournalLine.SETRANGE("Journal Batch Name", JournalBatch);
        if not GenJournalLine.IsEmpty() then
            GenJournalLine.DELETEALL;
    end;

    [Scope('Cloud')]
    procedure IanPostGeneralJournalLines(JournalTemplate: Code[20]; JournalBatch: Code[20])
    var
        GenJournalLine: Record "Gen. Journal Line";
    begin
        GenJournalLine.RESET;
        GenJournalLine.SETRANGE("Journal Template Name", JournalTemplate);
        GenJournalLine.SETRANGE("Journal Batch Name", JournalBatch);
        if GenJournalLine.FINDSET then
            CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Post", GenJournalLine);
    end;

    [Scope('Cloud')]
    procedure IanPreviewPostGeneralJournalLines(JournalTemplate: Code[20]; JournalBatch: Code[20])
    var
        GenJournalLine: Record "Gen. Journal Line";
        GenJnlPost: Codeunit "Gen. Jnl.-Post";
    begin
        GenJournalLine.RESET;
        GenJournalLine.SETRANGE("Journal Template Name", JournalTemplate);
        GenJournalLine.SETRANGE("Journal Batch Name", JournalBatch);
        if GenJournalLine.FINDSET then
            GenJnlPost.Preview(GenJournalLine);
    end;

    [Scope('Cloud')]
    procedure IanCreateGeneralJournalBatch(JournalTemplate: Code[20]; JournalBatch: Code[20])
    var
        GenJournalLine: Record "Gen. Journal Line";
        GenJournalBatch: Record "Gen. Journal Batch";
    begin
        GenJournalBatch.RESET;
        GenJournalBatch.SETRANGE("Journal Template Name", JournalTemplate);
        GenJournalBatch.SETRANGE(Name, JournalBatch);
        if GenJournalBatch.FINDFIRST then
            exit
        else begin
            GenJournalBatch."Journal Template Name" := JournalTemplate;
            GenJournalBatch.Name := JournalBatch;
            GenJournalBatch."Copy VAT Setup to Jnl. Lines" := false;
            GenJournalBatch.Description := 'Batch For ' + FORMAT(JournalBatch);
            GenJournalBatch.INSERT;
        end;
    end;

    procedure IanBuildLeaveJournal(JournalTemplate: Code[50]; JournalBatch: Code[50]; LineNo: Integer; LeaveCalenderCode: Code[20]; EmployeeCode: Code[20]; PostingDate: Date; LeaveAction: Enum "Leave Action"; DocNo: Code[20]; NoDays: Decimal; DescriptionPar: Text; Dim1: Code[70]; Dim2: Code[70]; LeaveType: Code[20]; StartDate: Date; EndDate: Date; ApplicationNo: Code[20])
    var
        LeaveJournal: Record "Leave Journal Line";
    begin
        LeaveJournal."Journal Template Name" := JournalTemplate;
        LeaveJournal."Journal Batch Name" := JournalBatch;
        LeaveJournal."Line No." := LineNo;
        LeaveJournal."Leave Calendar Code" := LeaveCalenderCode;
        LeaveJournal.Validate("Staff No.", EmployeeCode);
        LeaveJournal."Posting Date" := PostingDate;
        LeaveJournal."Leave Type" := LeaveType;
        //LeaveJournal.Validate("Leave Action",LeaveAction);
        LeaveJournal."Document No." := DocNo;
        LeaveJournal."No. of Days" := NoDays;
        LeaveJournal.Description := DescriptionPar;
        LeaveJournal."Global Dimension 1 Code" := Dim1;
        LeaveJournal."Global Dimension 2 Code" := Dim2;
        LeaveJournal."Leave Period Start Date" := StartDate;
        LeaveJournal."Leave Period End Date" := EndDate;
        LeaveJournal."Start Date" := StartDate;
        LeaveJournal."End Date" := EndDate;
        LeaveJournal."Leave Application No." := ApplicationNo;
        LeaveJournal.Validate("Leave Action",LeaveAction);
        if LeaveJournal."No. of Days" <> 0 then
            LeaveJournal.Insert;
    end;

    procedure IanDeleteLeaveJournalLines(JournalTemplate: Code[20]; JournalBatch: Code[20])
    var
        LeaveJournalLine: Record "Leave Journal Line";
    begin
        LeaveJournalLine.Reset();
        LeaveJournalLine.SetRange("Journal Template Name", JournalTemplate);
        LeaveJournalLine.SetRange("Journal Batch Name", JournalBatch);
        if LeaveJournalLine.FindSet then
            LeaveJournalLine.DeleteAll;
    end;

    procedure IanPostLeaveJournalLines(JournalTemplate: Code[20]; JournalBatch: Code[20])
    var
        LeaveJournalLine: Record "Leave Journal Line";
    begin
        LeaveJournalLine.Reset();
        LeaveJournalLine.SetRange("Journal Template Name", JournalTemplate);
        LeaveJournalLine.SetRange("Journal Batch Name", JournalBatch);
        if LeaveJournalLine.FindSet then
            CODEUNIT.Run(CODEUNIT::"HR Leave Jnl.- Post Batch", LeaveJournalLine);
    end;

    procedure IanCreateLeaveJournalBatch(JournalTemplate: Code[20]; JournalBatch: Code[20])
    var
        LeaveJournalLine: Record "Leave Journal Line";
        LeaveJournalBatch: Record "Leave Journal Batch";
    begin
        LeaveJournalBatch.Reset();
        LeaveJournalBatch.SetRange("Journal Template Name", JournalTemplate);
        LeaveJournalBatch.SetRange(Name, JournalBatch);
        if LeaveJournalBatch.FindFirst() then
            exit
        else begin
            LeaveJournalBatch."Journal Template Name" := JournalTemplate;
            LeaveJournalBatch.Name := UserId;
            LeaveJournalBatch.Description := 'Leave Batch For ' + Format(JournalBatch);
            LeaveJournalBatch.Insert;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Release Custom Documents", 'IanOnAfterReleaseLeaveApplication', '', false, false)]
    local procedure IanPostLeaveAfterApproval(var LeaveApp: Record "leave Application")
    var
        LeaveSetUp: Record "Leave Setup";
        LeaveJournal: Code[20];
        LeaveJournalLine: Record "Leave Journal Line";
        LeaveBatch: Code[30];
    begin
        LeaveSetUp.Get;
        LeaveJournal := LeaveSetUp."Leave Journal Template";
        LeaveBatch := LeaveSetUp."Leave Journal Batch";
        IanCreateLeaveJournalBatch(LeaveJournal, LeaveBatch);
        IanDeleteLeaveJournalLines(LeaveJournal, LeaveBatch);
        case LeaveApp."Nature of Application" of
            LeaveApp."Nature of Application"::"Leave Appliction":
                begin
                    IanBuildLeaveJournal(LeaveJournal, LeaveBatch, 1, LeaveApp."Leave Calender Code", LeaveApp."Employee No", Today,
                                         LeaveJournalLine."Leave Action"::Application,
                                         LeaveApp."Application No", LeaveApp."Days Applied", 'Leave application',
                                         LeaveApp."Global Dimension 1 Code", '', LeaveApp."Leave Code", LeaveApp."Start Date",
                                         LeaveApp."End Date", LeaveApp."Application No");
                end;
            LeaveApp."Nature of Application"::"Leave Reinstatement":
                begin
                    IanBuildLeaveJournal(LeaveJournal, LeaveBatch, 1, LeaveApp."Leave Calender Code", LeaveApp."Employee No", Today,
                                     LeaveJournalLine."Leave Action"::Reimbursement,
                                     LeaveApp."Application No", LeaveApp."Days to Reinstatement", LeaveApp."Justify Reinstatement",
                                     LeaveApp."Global Dimension 1 Code", '', LeaveApp."Leave Code", LeaveApp."Application Date",
                                     LeaveApp."Application Date", LeaveApp."Application No");
                end;
            LeaveApp."Nature of Application"::"Leave Reimbursement":
                begin
                    IanBuildLeaveJournal(LeaveJournal, LeaveBatch, 1, LeaveApp."Leave Calender Code", LeaveApp."Employee No", Today,
                                                             LeaveJournalLine."Leave Action"::Reimbursement,
                                                             LeaveApp."Application No", LeaveApp."Days To Reimburse", LeaveApp.Comments,
                                                             LeaveApp."Global Dimension 1 Code", '', LeaveApp."Leave Code", 0D,
                                                             0D, LeaveApp."Application No");
                end;
        end;
        IanPostLeaveJournalLines(LeaveJournal, LeaveBatch);
        IanOnAfterPostLeave(LeaveApp);
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnAfterPostLeave(LeaveApp: Record "leave Application")
    begin
    end;

    procedure IanPostSickLeaveAfterApproval(var LeaveApp: Record "leave Application")
    var
        LeaveSetUp: Record "Leave Setup";
        LeaveJournal: Code[20];
        LeaveJournalLine: Record "Leave Journal Line";
        LeaveBatch: Code[30];
    begin
        LeaveSetUp.Get;
        LeaveJournal := LeaveSetUp."Leave Journal Template";
        LeaveBatch := LeaveSetUp."Leave Journal Batch";
        IanCreateLeaveJournalBatch(LeaveJournal, LeaveBatch);
        IanDeleteLeaveJournalLines(LeaveJournal, LeaveBatch);
        if LeaveApp."Nature of Application" in [LeaveApp."Nature of Application"::"Leave Appliction"] then
            IanBuildLeaveJournal(LeaveJournal, LeaveBatch, 1, LeaveApp."Leave Calender Code", LeaveApp."Employee No", Today,
                                 LeaveJournalLine."Leave Action"::Application,
                                 LeaveApp."Application No", LeaveApp."Days Applied", 'Leave application',
                                 LeaveApp."Global Dimension 1 Code", '', LeaveApp."Leave Code", LeaveApp."Start Date",
                                 LeaveApp."End Date", LeaveApp."Application No");
        if LeaveApp."Nature of Application" in [LeaveApp."Nature of Application"::"Leave Reinstatement"] then
            IanBuildLeaveJournal(LeaveJournal, LeaveBatch, 1, LeaveApp."Leave Calender Code", LeaveApp."Employee No", Today,
                                 LeaveJournalLine."Leave Action"::Reimbursement,
                                 LeaveApp."Application No", LeaveApp."Days to Reinstatement", LeaveApp."Justify Reinstatement",
                                 LeaveApp."Global Dimension 1 Code", '', LeaveApp."Leave Code", LeaveApp."Application Date",
                                 LeaveApp."Application Date", LeaveApp."Application No");
        if LeaveApp."Nature of Application" in [LeaveApp."Nature of Application"::"Leave Reimbursement"] then
            IanBuildLeaveJournal(LeaveJournal, LeaveBatch, 1, LeaveApp."Leave Calender Code", LeaveApp."Employee No", Today,
                                 LeaveJournalLine."Leave Action"::Reimbursement,
                                 LeaveApp."Application No", LeaveApp."Days To Reimburse", LeaveApp.Comments,
                                 LeaveApp."Global Dimension 1 Code", '', LeaveApp."Leave Code", 0D,
                                 0D, LeaveApp."Application No");
        IanPostLeaveJournalLines(LeaveJournal, LeaveBatch);
        IanOnAfterPostLeave(LeaveApp);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::IanSoftFactory, 'IanOnAfterPostLeave', '', false, false)]
    local procedure IanInsertLeaveAllowanceToPayroll(LeaveApp: Record "leave Application")
    var
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        PayrollPeriods: Record "Payroll Periods";
        PayrollVitalSetup: Record "Payroll Vital Setup";
        Employee: Record Employee;
        EmployeePayrollScales: Record "Employee Payroll Scales";
    begin
        if not LeaveApp."Leave Allowance" then
            exit;
        Employee.Get(LeaveApp."Employee No");
        Employee.TestField(Grade);
        EmployeePayrollScales.Get(Employee.Grade);
        EmployeePayrollScales.TestField("Leave Allowance Amount");

        PayrollPeriods.Reset();
        PayrollPeriods.SetRange(Closed, false);
        if not PayrollPeriods.FindFirst() then
            Error('No open payroll period was found');

        PayrollTransactionCode.Reset();
        PayrollTransactionCode.SetRange("P10 Allowance Type", PayrollTransactionCode."P10 Allowance Type"::Leave);
        if not PayrollTransactionCode.FindFirst() then
            Error('No leave allowance transaction code was found');

        PayrollEmployeeTransaction.Init;
        PayrollEmployeeTransaction.Validate("Employee Code", LeaveApp."Employee No");
        PayrollEmployeeTransaction.Validate("Payroll Period", PayrollPeriods."Start Date");
        PayrollEmployeeTransaction."Period Month" := PayrollPeriods."Period Month";
        PayrollEmployeeTransaction."Period Year" := PayrollPeriods."Period Year";
        PayrollEmployeeTransaction.Validate("Transaction Code", PayrollTransactionCode."Transaction Code");
        PayrollEmployeeTransaction.Amount := EmployeePayrollScales."Leave Allowance Amount";
        PayrollEmployeeTransaction."Temporary Transaction" := true;
        if PayrollEmployeeTransaction.Insert then
            Message('Leave Allowance successfully created on payroll');
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Release Custom Documents", 'IanOnAfterReleaseMedicalClaim', '', false, false)]
    procedure IanPostMedicalAfterApproval(var MedicalCoverReceipt: Record "Medical Cover Receipt")
    var
        LeaveSetUp: Record "Medical Cover Setup";
        LeaveJournal: Code[20];
        LeaveJournalLine: Record "Medical Journal Line";
        LeaveBatch: Code[30];
    begin
        LeaveSetUp.Get;
        LeaveJournal := LeaveSetUp."Leave Journal Template";
        LeaveBatch := LeaveSetUp."Leave Journal Batch";
        IanCreateMedicalJournalBatch(LeaveJournal, LeaveBatch);
        IanDeleteMedicalJournalLines(LeaveJournal, LeaveBatch);
        IanBuildMedicalJournal(LeaveJournal, LeaveBatch, 1, MedicalCoverReceipt."Medical Calender Code", MedicalCoverReceipt."Employee No", Today,
                             LeaveJournalLine."Medical Entry Type"::Negative,
                             MedicalCoverReceipt."Application No", MedicalCoverReceipt."Receipt Amount" + MedicalCoverReceipt."Drugs Amount", MedicalCoverReceipt.Comments,
                             MedicalCoverReceipt."Global Dimension 1 Code", '', MedicalCoverReceipt."Cover Type", MedicalCoverReceipt."Start Date",
                             MedicalCoverReceipt."End Date", MedicalCoverReceipt."Application No");
        IanPostMedicalJournalLines(LeaveJournal, LeaveBatch);
        IanOnAfterPostMedical(MedicalCoverReceipt);
    end;

    procedure IanBuildMedicalJournal(JournalTemplate: Code[50]; JournalBatch: Code[50]; LineNo: Integer; LeaveCalenderCode: Code[20]; EmployeeCode: Code[20]; PostingDate: Date; LeaveEntryType: Option Positive,Negative,Reimbursement; DocNo: Code[20]; NoDays: Decimal; DescriptionPar: Text; Dim1: Code[20]; Dim2: Code[20]; LeaveType: Code[20]; StartDate: Date; EndDate: Date; ApplicationNo: Code[20])
    var
        LeaveJournal: Record "Medical Journal Line";
    begin
        LeaveJournal."Journal Template Name" := JournalTemplate;
        LeaveJournal."Journal Batch Name" := JournalBatch;
        LeaveJournal."Line No." := LineNo;
        LeaveJournal."Medical Calendar Code" := LeaveCalenderCode;
        LeaveJournal.Validate("Staff No.", EmployeeCode);
        LeaveJournal."Posting Date" := PostingDate;
        LeaveJournal."Medical Type" := LeaveType;
        LeaveJournal."Medical Entry Type" := LeaveEntryType;
        LeaveJournal."Document No." := DocNo;
        LeaveJournal.Amount := NoDays;
        LeaveJournal.Description := DescriptionPar;
        LeaveJournal."Global Dimension 1 Code" := Dim1;
        LeaveJournal."Global Dimension 2 Code" := Dim2;
        LeaveJournal."Medical Period Start Date" := StartDate;
        LeaveJournal."Medical Period End Date" := EndDate;
        LeaveJournal."Start Date" := StartDate;
        LeaveJournal."End Date" := EndDate;
        LeaveJournal."Medical Application No." := ApplicationNo;
        if LeaveJournal.Amount <> 0 then
            LeaveJournal.Insert;
    end;

    procedure IanDeleteMedicalJournalLines(JournalTemplate: Code[20]; JournalBatch: Code[20])
    var
        LeaveJournalLine: Record "Medical Journal Line";
    begin
        LeaveJournalLine.Reset();
        LeaveJournalLine.SetRange("Journal Template Name", JournalTemplate);
        LeaveJournalLine.SetRange("Journal Batch Name", JournalBatch);
        if LeaveJournalLine.FindSet then
            LeaveJournalLine.DeleteAll;
    end;

    procedure IanPostMedicalJournalLines(JournalTemplate: Code[20]; JournalBatch: Code[20])
    var
        LeaveJournalLine: Record "Medical Journal Line";
    begin
        LeaveJournalLine.Reset();
        LeaveJournalLine.SetRange("Journal Template Name", JournalTemplate);
        LeaveJournalLine.SetRange("Journal Batch Name", JournalBatch);
        if LeaveJournalLine.FindSet then
            CODEUNIT.Run(CODEUNIT::"HR Medical Jnl.- Post Batch", LeaveJournalLine);
    end;

    procedure IanCreateMedicalJournalBatch(JournalTemplate: Code[20]; JournalBatch: Code[20])
    var
        LeaveJournalLine: Record "Medical Journal Line";
        LeaveJournalBatch: Record "Medical Journal Batch";
    begin
        LeaveJournalBatch.Reset();
        LeaveJournalBatch.SetRange("Journal Template Name", JournalTemplate);
        LeaveJournalBatch.SetRange(Name, JournalBatch);
        if LeaveJournalBatch.FindFirst() then
            exit
        else begin
            LeaveJournalBatch."Journal Template Name" := JournalTemplate;
            LeaveJournalBatch.Name := UserId;
            LeaveJournalBatch.Description := 'Medical Batch For ' + Format(JournalBatch);
            LeaveJournalBatch.Insert;
        end;
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnAfterPostMedical(var MedicalCover: Record "Medical Cover Receipt")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::IanSoftFactory, 'IanOnAfterPostMedical', '', false, false)]
    local procedure IanChangeMedicalStatusAfterPosting(var MedicalCover: Record "Medical Cover Receipt")
    begin
        MedicalCover.Posted := true;
        MedicalCover.Modify(true);
        Message('Medical Claim No. %1 has been successfully posted', MedicalCover."Application No");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::IanSoftFactory, 'IanOnAfterPostLeave', '', false, false)]
    local procedure IanChangeLeaveStatusAfterPosting(LeaveApp: Record "leave Application")
    begin
        LeaveApp.Posted := true;
            LeaveApp.Status := LeaveApp.Status::Approved;
        LeaveApp.Modify(true);
        Message('Leave Application No. %1 has been successfully posted', LeaveApp."Application No");
    end;

    procedure IanSendEmailWithoutAttachement(Recipients: List of [Text]; Subject: Text; Body: Text)
    var
        Mail: Codeunit "Email Message";
        Email: Codeunit Email;
    begin
        if Recipients.Count <> 0 then begin
            Mail.Create(Recipients, Subject, Body, true);
            Email.Send(Mail);
        end;
    end;

    procedure IanSendEmailWithSingleAttachement(Recipients: List of [Text]; Subject: Text; Body: Text; AttachmentName: Text; AttachmentType: Option PDF,Excel,Word; inStreamReport: InStream)
    var
        Mail: Codeunit "Email Message";
        Email: Codeunit Email;
    begin
        if (Subject <> '') and (Body <> '') then begin
            Mail.Create(Recipients, Subject, Body, true);
            case AttachmentType of
                AttachmentType::PDF:
                    Mail.AddAttachment(AttachmentName + '.pdf', 'PDF', inStreamReport);
                AttachmentType::Excel:
                    Mail.AddAttachment(AttachmentName + '.xlsx', 'Excel', inStreamReport);
                AttachmentType::Word:
                    Mail.AddAttachment(AttachmentName + '.docx', 'Word', inStreamReport);
            end;
            Email.Send(Mail);
        end;
    end;

    // [EventSubscriber(ObjectType::Codeunit, 50256, 'IanOnBeforeRejectApprovalRequest', '', false, false)]
    // local procedure IanCheckForRejectionComments(ApprovalEntry: Record "Approval Entry")
    // var
    //     ApprovalCommentLine: Record "Approval Comment Line";
    // begin
    //     ApprovalCommentLine.Reset();
    //     ApprovalCommentLine.SetRange("Table ID", ApprovalEntry."Table ID");
    //     ApprovalCommentLine.SetRange("User ID", UserId);
    //     if ApprovalCommentLine.IsEmpty then
    //         Error('You must atleast state one rejection reason');
    // end;

    procedure IanPostLeaveJournalLinesAccrual(JournalTemplate: Code[20]; JournalBatch: Code[20])
    var
        LeaveJournalLine: Record "Leave Journal Line";
    begin
        LeaveJournalLine.Reset();
        LeaveJournalLine.SetRange("Journal Template Name", JournalTemplate);
        LeaveJournalLine.SetRange("Journal Batch Name", JournalBatch);
        if LeaveJournalLine.FindSet then
            CODEUNIT.Run(CODEUNIT::"HR Leave Post Batch Accrual", LeaveJournalLine);
    end;

    procedure IanGetLeaveBalance(EmployeeCode: Code[50]; LeaveType: Code[50]; LeaveCalendar: Code[50]): Decimal
    var
        LeaveLedgerEntries: Record "Leave Ledger Entries";
    begin
        LeaveLedgerEntries.Reset();
        LeaveLedgerEntries.SetRange("Leave Type", LeaveType);
        LeaveLedgerEntries.SetRange("Employee No.", EmployeeCode);
        LeaveLedgerEntries.SetRange("Leave Year Code", LeaveCalendar);
        if LeaveLedgerEntries.FindSet then begin
            LeaveLedgerEntries.CalcSums(Quantity);
            exit(LeaveLedgerEntries.Quantity);
        end;
    end;

    procedure IanCreateLeaveApplication(EmployeeNo: Code[50]; LeaveType: Code[50]): Boolean
    var
        leaveApplication: Record "leave Application";
        NoSeriesManagement: Codeunit "No. Series";
        LeaveNo: Code[50];
        LeaveSetup: Record "Leave Setup";
        LeaveCalendar: Record "Leave Calendar";
    begin
        LeaveSetup.Get;
        leaveApplication.Init;
        LeaveNo := NoSeriesManagement.GetNextNo(LeaveSetup."Leave Application Nos.", 0D, true);
        leaveApplication."Application No" := LeaveNo;
        leaveApplication."System Entry" := true;
        leaveApplication."Employee No" := EmployeeNo;
        leaveApplication.Validate("Employee No");
        leaveApplication."Leave Code" := LeaveType;
        leaveApplication."Created By" := UserId;
        leaveApplication."Created On" := Today;
        leaveApplication."Application Date" := Today;
        LeaveCalendar.Reset();
        LeaveCalendar.SetRange("Current Leave Calendar", true);
        if LeaveCalendar.FindFirst() then
            leaveApplication."Leave Calender Code" := LeaveCalendar."Calendar Code";
        if leaveApplication.Insert then
            Message('Leave No. %1 has been initiated', LeaveNo);
    end;

    procedure IanCheckIfItsSickLeave(LeaveCode: Code[20]): Boolean
    var
        LeaveTypes: Record "Leave Types";
    begin
        LeaveTypes.Reset();
        LeaveTypes.SetRange("Unlimited Days", true);
        LeaveTypes.SetRange(Code, LeaveCode);
        exit(LeaveTypes.FindFirst);
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnConvertOvertimeToLeave(Employee: Record Employee)
    begin
    end;

    local procedure IanSumAllNonConvertedOvertime(EmployeeNo: Code[20]): Decimal
    var
        EmployeeOvertimeApplication: Record "Employee Overtime Application";
    begin
        EmployeeOvertimeApplication.Reset();
        EmployeeOvertimeApplication.SetRange(Status, EmployeeOvertimeApplication.Status::Approved);
        EmployeeOvertimeApplication.SetRange("Employee No", EmployeeNo);
        if EmployeeOvertimeApplication.FindSet then begin
            EmployeeOvertimeApplication.CalcFields("Hours Worked");
            exit(EmployeeOvertimeApplication."Hours Worked");
        end else
            Error('No Approved Overtime Applications for this employee were found');
    end;

    local procedure IanDivideHoursWorked(HoursWorked: Decimal): Decimal
    var
        HumanResourcesSetup: Record "Human Resources Setup";
    begin
        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("Working Hours in a Day");
        exit(HoursWorked / HumanResourcesSetup."Working Hours in a Day")
    end;

    local procedure IanPostTheHoursAsLeave(EmployeeCode: Code[50]; LeaveDays: Decimal)
    var
        LeaveSetup: Record "Leave Setup";
        LeaveTypes: Record "Leave Types";
        LeaveJournal: Code[50];
        LeaveBatch: Code[50];
        LeaveCalendar: Record "Leave Calendar";
        LeaveJournalLine: Record "Leave Journal Line";
        Employee: Record Employee;
    begin
        if Employee.Get(EmployeeCode) then begin
            LeaveSetup.Get;
            LeaveCalendar.Reset();
            LeaveCalendar.SetRange("Current Leave Calendar", true);
            if LeaveCalendar.FindFirst() then begin
                LeaveTypes.Reset();
                LeaveTypes.SetRange("Is Annual Leave", true);
                if LeaveTypes.FindFirst() then begin
                    LeaveJournal := LeaveSetup."Leave Journal Template";
                    LeaveBatch := LeaveSetup."Leave Journal Batch";
                    IanCreateLeaveJournalBatch(LeaveJournal, LeaveBatch);
                    IanDeleteLeaveJournalLines(LeaveJournal, LeaveBatch);

                    IanBuildLeaveJournal(LeaveJournal, LeaveBatch, 1, LeaveCalendar."Calendar Code", EmployeeCode, Today,
                                         LeaveJournalLine."Leave Action"::Reimbursement,
                                         'OVERTIME', LeaveDays, 'Overtime converted to Leave',
                                         Employee."Global Dimension 1 Code", '', LeaveTypes.Code, 0D,
                                         0D, 'OVERTIME');
                end;
                IanPostLeaveJournalLines(LeaveJournal, LeaveBatch);
            end;
        end;
    end;

    local procedure IanChangeStatusOfOvertime(OvertimeNo: Code[30])
    var
        EmployeeOvertimeApplication: Record "Employee Overtime Application";
    begin
        if EmployeeOvertimeApplication.Get(OvertimeNo) then begin
            EmployeeOvertimeApplication.Validate(Status, EmployeeOvertimeApplication.Status::Converted);
            EmployeeOvertimeApplication.Modify(true);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::IanSoftFactory, 'IanOnConvertOvertimeToLeave', '', false, false)]
    local procedure IanConvertOvertimeToLeaveDays(Employee: Record Employee)
    var
        TotalHours: Decimal;
        ResultingDays: Decimal;
        EmployeeOvertimeApplication: Record "Employee Overtime Application";
    begin
        TotalHours := IanSumAllNonConvertedOvertime(Employee."No.");
        ResultingDays := IanDivideHoursWorked(TotalHours);
        IanPostTheHoursAsLeave(Employee."No.", ResultingDays);
        EmployeeOvertimeApplication.Reset();
        EmployeeOvertimeApplication.SetRange("Employee No", Employee."No.");
        EmployeeOvertimeApplication.SetRange(Status, EmployeeOvertimeApplication.Status::Approved);
        if EmployeeOvertimeApplication.FindSet then
            repeat
                IanChangeStatusOfOvertime(EmployeeOvertimeApplication."No.");
            until EmployeeOvertimeApplication.Next = 0;
    end;

    procedure IanCheckIDNumber(curr_IDNo: Code[20]) Exists: Boolean
    var
        IDFOUNDERROR: Label 'ID No [ %1  ] is already in use in the System by an Employee.';
        HREmp: Record Employee;
    begin
        //Check if ID Number is being used by another staff member
        Exists := false;

        HREmp.Reset();
        HREmp.SetRange(HREmp."National ID", curr_IDNo);
        Exists := HREmp.Find;
        if Exists then Error(IDFOUNDERROR);
    end;

    procedure FnCreateGnlJournalLine(TemplateName: Text; BatchName: Text; DocumentNo: Code[30]; LineNo: Integer; AccountType: Enum "Gen. Journal Account Type"; AccountNo: Code[50]; TransactionDate: Date; TransactionAmount: Decimal; Dimension1: Code[40]; Dimension2: Code[40]; ExternalDocumentNo: Code[50]; TransactionDescription: Text; PaymentMethod: Code[50]; Currency: Code[10]; AppliesToDocType: Enum "Gen. Journal Document Type"; AppliesToDocNo: Code[50]; CurrencyFactor: Decimal; SourceNo: Code[100]; BudgetCode: Code[20])
    var
        GenJournalLine: Record "Gen. Journal Line";
        Employee: Record Employee;
        RequestHeader: Record "Request Header";
        FAsset: Record "Fixed Asset";
        FADepreciationBook: Record "FA Depreciation Book";
    begin
        GenJournalLine.Init;
        GenJournalLine."Journal Template Name" := TemplateName;
        GenJournalLine."Journal Batch Name" := BatchName;
        GenJournalLine."Document No." := DocumentNo;
        GenJournalLine."Line No." := LineNo;
        GenJournalLine."Account Type" := AccountType;
        GenJournalLine."Account No." := AccountNo;
        GenJournalLine.Validate(GenJournalLine."Account No.");
        if FAsset.Get(AccountNo) then
            GenJournalLine."FA Posting Type" := GenJournalLine."FA Posting Type"::"Acquisition Cost";
        FADepreciationBook.Reset();
        FADepreciationBook.SetRange("FA No.", AccountNo);
        if FADepreciationBook.FindFirst() then
            GenJournalLine."Depreciation Book Code" := FADepreciationBook."Depreciation Book Code";

        GenJournalLine."Posting Date" := TransactionDate;
        GenJournalLine."Currency Code" := Currency;
        GenJournalLine."Currency Factor" := CurrencyFactor;
        GenJournalLine.Validate(GenJournalLine."Currency Code");
        GenJournalLine.Description := TransactionDescription;
        GenJournalLine.Amount := TransactionAmount;
        GenJournalLine.Validate(Amount);
        GenJournalLine."External Document No." := ExternalDocumentNo;
        GenJournalLine.Validate(GenJournalLine.Amount);
        GenJournalLine."Shortcut Dimension 1 Code" := Dimension1;
        GenJournalLine."Shortcut Dimension 2 Code" := Dimension2;
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine."Applies-to Doc. Type" := AppliesToDocType;
        GenJournalLine."Applies-to Doc. No." := AppliesToDocNo;
        GenJournalLine."Payment Method Code" := PaymentMethod;
        GenJournalLine."Source No." := SourceNo;
        if Employee.Get(SourceNo) then
            GenJournalLine."Source Type" := GenJournalLine."Source Type"::Employee;
        if RequestHeader.Get(DocumentNo) then begin
            if RequestHeader."Request Type" in [RequestHeader."Request Type"::"Salary Advance"] then begin
                IanCreateReasonCode('SALADV', 'Salary Advance');
                GenJournalLine."Reason Code" := 'SALADV';
            end;
            if RequestHeader."Request Type" in [RequestHeader."Request Type"::Imprest] then begin
                IanCreateReasonCode('IMPREST', 'Staff Imprest');
                GenJournalLine."Reason Code" := 'IMPREST';
            end;
        end;
        if GenJournalLine.Amount <> 0 then
            GenJournalLine.Insert;
    end;
    procedure FnCreateGnlJournalLine(TemplateName: Text; BatchName: Text; DocumentNo: Code[30]; LineNo: Integer; AccountType: Enum "Gen. Journal Account Type"; AccountNo: Code[50]; TransactionDate: Date; TransactionAmount: Decimal; Dimension1: Code[40]; Dimension2: Code[40]; ExternalDocumentNo: Code[50]; TransactionDescription: Text; PaymentMethod: Code[50]; Currency: Code[10] )
    var
        GenJournalLine: Record "Gen. Journal Line";
        Employee: Record Employee;
        RequestHeader: Record "Request Header";
        FAsset: Record "Fixed Asset";
        FADepreciationBook: Record "FA Depreciation Book";
    begin
        GenJournalLine.Init;
        GenJournalLine."Journal Template Name" := TemplateName;
        GenJournalLine."Journal Batch Name" := BatchName;
        GenJournalLine."Document No." := DocumentNo;
        GenJournalLine."Line No." := LineNo;
        GenJournalLine."Account Type" := AccountType;
        GenJournalLine."Account No." := AccountNo;
        GenJournalLine.Validate(GenJournalLine."Account No.");
        if FAsset.Get(AccountNo) then
            GenJournalLine."FA Posting Type" := GenJournalLine."FA Posting Type"::"Acquisition Cost";
        FADepreciationBook.Reset();
        FADepreciationBook.SetRange("FA No.", AccountNo);
        if FADepreciationBook.FindFirst() then
            GenJournalLine."Depreciation Book Code" := FADepreciationBook."Depreciation Book Code";

        GenJournalLine."Posting Date" := TransactionDate;
        GenJournalLine."Currency Code" := Currency;

        GenJournalLine.Validate(GenJournalLine."Currency Code");
        GenJournalLine.Description := TransactionDescription;
        GenJournalLine.Amount := TransactionAmount;
        GenJournalLine.Validate(Amount);
        GenJournalLine."External Document No." := ExternalDocumentNo;
        GenJournalLine.Validate(GenJournalLine.Amount);
        GenJournalLine."Shortcut Dimension 1 Code" := Dimension1;
        GenJournalLine."Shortcut Dimension 2 Code" := Dimension2;
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        // GenJournalLine."Applies-to Doc. Type" := AppliesToDocType;
        // GenJournalLine."Applies-to Doc. No." := AppliesToDocNo;
        GenJournalLine."Payment Method Code" := PaymentMethod;
        // GenJournalLine."Source No." := SourceNo;      
        if GenJournalLine.Amount <> 0 then
            GenJournalLine.Insert;
    end;
    procedure FnCreateGnlJournalLineBalanced(TemplateName: Text; BatchName: Text; DocumentNo: Code[30]; LineNo: Integer; AccountType: Enum "Gen. Journal Account Type"; AccountNo: Code[50]; TransactionDate: Date; TransactionDescription: Text; BalancingAccountType: Enum "Gen. Journal Account Type"; BalancingAccountNo: Code[50]; TransactionAmount: Decimal; Dimension1: Code[40]; Dimension2: Code[40]; ExtDocNo: Code[20]; AppliesToDocType: Enum "Gen. Journal Document Type"; AppliesToDocNo: Code[50]; CurrencyCode: Code[20]; CurrencyFactor: Decimal; SourceNo: Code[100])
    var
        GenJournalLine: Record "Gen. Journal Line";
        Employee: Record Employee;
        FAsset: Record "Fixed Asset";
    begin
        GenJournalLine.Init;
        GenJournalLine."Journal Template Name" := TemplateName;
        GenJournalLine."Journal Batch Name" := BatchName;
        GenJournalLine."Document No." := DocumentNo;
        GenJournalLine."Line No." := LineNo;
        GenJournalLine."Account Type" := AccountType;
        GenJournalLine."Document Type" := GenJournalLine."Document Type"::Invoice;
        GenJournalLine."Account No." := AccountNo;
        GenJournalLine.Validate(GenJournalLine."Account No.");
        GenJournalLine."Posting Date" := TransactionDate;
        GenJournalLine.Description := TransactionDescription;
        GenJournalLine."Currency Factor" := CurrencyFactor;
        GenJournalLine."Currency Code" := CurrencyCode;
        GenJournalLine.Amount := TransactionAmount;
        GenJournalLine.Validate(GenJournalLine.Amount);
        GenJournalLine."Bal. Account Type" := BalancingAccountType;
        GenJournalLine."Bal. Account No." := BalancingAccountNo;
        GenJournalLine."External Document No." := ExtDocNo;
        GenJournalLine.Validate(GenJournalLine."Bal. Account No.");
        GenJournalLine."Shortcut Dimension 1 Code" := Dimension1;
        GenJournalLine."Shortcut Dimension 2 Code" := Dimension2;
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 1 Code");
        GenJournalLine.Validate(GenJournalLine."Shortcut Dimension 2 Code");
        GenJournalLine."Applies-to Doc. Type" := AppliesToDocType;
        GenJournalLine."Applies-to Doc. No." := AppliesToDocNo;
        GenJournalLine."Source No." := SourceNo;
        if Employee.Get(SourceNo) then
            GenJournalLine."Source Type" := GenJournalLine."Source Type"::Employee;
        if GenJournalLine.Amount <> 0 then
            GenJournalLine.Insert;
    end;
    procedure IanCreateEmailEntries(Recipient: Text; Subject: Text; Body: Text; DateToSend: Date; Regards: Text; CC: Text; SenderName: Text; SenderAddress: Text; EmailType: Option)
    var
        EmailEntries: Record "Email Entries";
    begin
        EmailEntries.Init;
        EmailEntries."Entry No." := EmailEntries.Count + 1;
        EmailEntries.Subject := Subject;
        EmailEntries.Recepient := Recipient;
        EmailEntries.Body := Body;
        EmailEntries."Date to Send" := DateToSend;
        EmailEntries.Regards := Regards;
        EmailEntries.CC := CC;
        EmailEntries."Sender Name" := SenderName;
        EmailEntries."Sender Address" := SenderAddress;
        EmailEntries."Email Type" := EmailType;
        EmailEntries.Insert;
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Release Custom Documents", 'IanOnAfterReleaseLeaveRecall', '', false, false)]
    local procedure IanPostLeaveRecallAfterApproval(var LeaveRecall: Record "leave Recall")
    var
        LeaveSetUp: Record "Leave Setup";
        LeaveJournal: Code[20];
        LeaveJournalLine: Record "Leave Journal Line";
        LeaveBatch: Code[30];
    begin
        LeaveSetUp.Get;
        LeaveJournal := LeaveSetUp."Leave Journal Template";
        LeaveBatch := LeaveSetUp."Leave Journal Batch";
        IanCreateLeaveJournalBatch(LeaveJournal, LeaveBatch);
        IanDeleteLeaveJournalLines(LeaveJournal, LeaveBatch);
        IanBuildLeaveJournal(LeaveJournal, LeaveBatch, 1, LeaveRecall."Leave Calender Code", LeaveRecall."Employee No", Today,
                             LeaveJournalLine."Leave Action"::Reimbursement,
                             LeaveRecall."Recall No", LeaveRecall."Days To Recall", 'Leave recall',
                             LeaveRecall."Global Dimension 1 Code", '', LeaveRecall."Leave Code", LeaveRecall."Start Date",
                             LeaveRecall."End Date", LeaveRecall."Recall No");
        IanPostLeaveJournalLines(LeaveJournal, LeaveBatch);
    end;

    local procedure IanCreateReasonCode("Code": Code[20]; Description: Text)
    var
        ReasonCode: Record "Reason Code";
    begin
        ReasonCode.Init;
        ReasonCode.Code := Code;
        ReasonCode.Description := Description;
        if not ReasonCode.Get(Code) then
            ReasonCode.Insert;
    end;

    procedure IanCheckOverdrawal(BankN: Code[20]; BalanceN: Decimal)
    var
        BankAccount: Record "Bank Account";
    begin
        if BankAccount.Get(BankN) then begin
            BankAccount.CalcFields(Balance);
            if BankAccount.Balance < BalanceN then
                Error('The System can not allow overdrawing of cash book %1 by %2', BankAccount.Name, BankAccount.Balance - BalanceN);
        end;
    end;

    procedure IanIsWebServiceUser(UID: Code[70]): Boolean
    var
        ActiveSession: Record "Active Session";
        //ServerInstance: Record "Server Instance";
        ActiveInstanceNo: Integer;
    begin

        if GuiAllowed = true then
            exit(false)
        else
            exit(true);
    end;

    procedure IsHRAdmin(User: Code[50]): Boolean
    var
        UserSetup: Record "User Setup";
    begin
        if UserSetup.Get(User) then
            if UserSetup."Is HR Admin" then
                exit(true);
    end;

    procedure IanGetEmployeeNoFromTable(TableID: Integer; PrimaryKeyField: Code[20]): Code[50]
    var
        LeaveApp: Record "leave Application";
        RequestHeader: Record "Request Header";
        AppraisalHeader: Record "Appraisal Header";
        leaveRecall: Record "leave Recall";
        EmployeeChangeRequest: Record "Employee Change Request";
        EmployeeOvertimeApplication: Record "Employee Overtime Application";
        EmployeeExit: Record "Employee Exit";
        LeavePlan: Record "Leave Plan";
        TrainingApplication: Record "Training Application";
        JobRequisition: Record "Job Requisition";
    begin

        case TableID of
            Database::"Employee Change Request":
                begin
                    if EmployeeChangeRequest.Get(PrimaryKeyField) then begin
                        if EmployeeChangeRequest."Nature of Change" in [EmployeeChangeRequest."Nature of Change"::"Contract Renewal", EmployeeChangeRequest."Nature of Change"::"Asset Assignment"] then
                            exit(EmployeeChangeRequest."Created By")
                        else
                            exit(EmployeeChangeRequest."Employee No");
                    end;
                end;
            Database::"leave Application":
                begin
                    if LeaveApp.Get(PrimaryKeyField) then
                        exit(LeaveApp."Created By");
                end;
            Database::"Request Header":
                begin
                    if RequestHeader.Get(PrimaryKeyField) then
                        exit(RequestHeader."Created By");
                end;
            Database::"Appraisal Header":
                begin
                    if AppraisalHeader.Get(PrimaryKeyField) then
                        exit(AppraisalHeader."Created By");
                end;
            Database::"leave Recall":
                begin
                    if leaveRecall.Get(PrimaryKeyField) then
                        exit(leaveRecall."Created By");
                end;
            Database::"Employee Overtime Application":
                begin
                    if EmployeeOvertimeApplication.Get(PrimaryKeyField) then
                        exit(EmployeeOvertimeApplication."Created by");
                end;
            Database::"Employee Exit":
                begin
                    if EmployeeExit.Get(PrimaryKeyField) then
                        exit(EmployeeExit."Created By");
                end;
            Database::"Leave Plan":
                begin
                    if LeavePlan.Get(PrimaryKeyField) then
                        exit(LeavePlan."Created By");
                end;
            Database::"Job Requisition":
                begin
                    if JobRequisition.Get(PrimaryKeyField) then
                        exit(JobRequisition."Created By");
                end;
            Database::"Training Application":
                begin
                    if TrainingApplication.Get(PrimaryKeyField) then
                        exit(TrainingApplication."Created By");
                end;
        end;
    end;


    procedure IanGetCreatedBy(TableID: Integer; PrimaryKeyField: Code[20]): Code[70]
    var
        LeaveApp: Record "leave Application";
        RequestHeader: Record "Request Header";
        AppraisalHeader: Record "Appraisal Header";
        leaveRecall: Record "leave Recall";
        EmployeeChangeRequest: Record "Employee Change Request";
        EmployeeOvertimeApplication: Record "Employee Overtime Application";
        EmployeeExit: Record "Employee Exit";
        LeavePlan: Record "Leave Plan";
        TrainingApplication: Record "Training Application";
        JobRequisition: Record "Job Requisition";
    begin
        case TableID of
            Database::"Employee Change Request":
                begin
                    if EmployeeChangeRequest.Get(PrimaryKeyField) then begin
                        if EmployeeChangeRequest."Nature of Change" in [EmployeeChangeRequest."Nature of Change"::"Contract Renewal", EmployeeChangeRequest."Nature of Change"::"Asset Assignment"] then
                            exit(EmployeeChangeRequest."Created By")
                        else
                            exit(EmployeeChangeRequest."Employee No");
                    end;
                end;
            Database::"leave Application":
                begin
                    if LeaveApp.Get(PrimaryKeyField) then
                        exit(LeaveApp."Created By");
                end;
            Database::"Request Header":
                begin
                    if RequestHeader.Get(PrimaryKeyField) then
                        exit(RequestHeader."Created By");
                end;
            Database::"Appraisal Header":
                begin
                    if AppraisalHeader.Get(PrimaryKeyField) then
                        exit(AppraisalHeader."Created By");
                end;
            Database::"leave Recall":
                begin
                    if leaveRecall.Get(PrimaryKeyField) then
                        exit(leaveRecall."Created By");
                end;
            Database::"Employee Overtime Application":
                begin
                    if EmployeeOvertimeApplication.Get(PrimaryKeyField) then
                        exit(EmployeeOvertimeApplication."Created by");
                end;
            Database::"Employee Exit":
                begin
                    if EmployeeExit.Get(PrimaryKeyField) then
                        exit(EmployeeExit."Created By");
                end;
            Database::"Leave Plan":
                begin
                    if LeavePlan.Get(PrimaryKeyField) then
                        exit(LeavePlan."Created By");
                end;
            Database::"Job Requisition":
                begin
                    if JobRequisition.Get(PrimaryKeyField) then
                        exit(JobRequisition."Created By");
                end;
            Database::"Training Application":
                begin
                    if TrainingApplication.Get(PrimaryKeyField) then
                        exit(TrainingApplication."Created By");
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Release Custom Documents", 'IanOnAfterReleaseOvertimeApplication', '', false, false)]
    local procedure IanConvertOvertimeToPay(var OvertimeApplication: Record "Employee Overtime Application")
    var
        TotalHours: Decimal;
        ResultingDays: Decimal;
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        PayrollPeriods: Record "Payroll Periods";
        PayrollVitalSetup: Record "Payroll Vital Setup";
        OvertimeLines: Record "Overtime Lines";
        DateVar: Record Date;
        Weekends: Decimal;
        Weekdays: Decimal;
        PayrollSalaryCard: Record "Payroll Salary Card";
        HumanResourcesSetup: Record "Human Resources Setup";

    begin

        HumanResourcesSetup.Get;
        if HumanResourcesSetup."Cut off Date S Advance" < Date2DMY(Today, 1) then
            exit;
        PayrollPeriods.Reset();
        PayrollPeriods.SetRange(Closed, false);
        if not PayrollPeriods.FindFirst() then
            Error('No open payroll period was found');

        PayrollTransactionCode.Reset();
        PayrollTransactionCode.SetRange("Special Transactions", PayrollTransactionCode."Special Transactions"::Overtime);
        if not PayrollTransactionCode.FindFirst() then
            Error('No overtime transaction code was found');

        PayrollVitalSetup.Get;
        PayrollVitalSetup.TestField("Weekdays Multiplier");
        PayrollVitalSetup.TestField("Weekend Multiplier");
        PayrollVitalSetup.TestField("Monthly Working Days");
        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("Working Hours in a Day");
        OvertimeApplication.CalcFields("Hours Worked");



        OvertimeLines.Reset();
        OvertimeLines.SetRange("Application No", OvertimeApplication."No.");
        OvertimeLines.SetFilter("Start Time", '<>%1', 0T);
        OvertimeLines.SetFilter("End Time", '<>%1', 0T);
        OvertimeLines.SetFilter(Date, '<>%1', 0D);
        if OvertimeLines.FindSet then begin
            repeat
                DateVar.Reset();
                DateVar.SetRange("Period Start", OvertimeLines.Date);
                DateVar.SetRange("Period Type", DateVar."Period Type"::Date);
                if DateVar.FindFirst() then
                    if DateVar."Period Name" in ['Saturday', 'Sunday'] then
                        Weekends += PayrollVitalSetup."Weekend Multiplier" * OvertimeLines."Hours Worked"
                    else
                        Weekdays += PayrollVitalSetup."Weekdays Multiplier" * OvertimeLines."Hours Worked";
            until OvertimeLines.Next = 0;
        end;

        PayrollSalaryCard.Get(OvertimeApplication."Employee No");

        PayrollEmployeeTransaction.Init;
        PayrollEmployeeTransaction.Validate("Employee Code", OvertimeApplication."Employee No");
        PayrollEmployeeTransaction.Validate("Payroll Period", PayrollPeriods."Start Date");
        PayrollEmployeeTransaction."Period Month" := PayrollPeriods."Period Month";
        PayrollEmployeeTransaction."Period Year" := PayrollPeriods."Period Year";
        PayrollEmployeeTransaction.Validate("Transaction Code", PayrollTransactionCode."Transaction Code");
        PayrollEmployeeTransaction.Amount := ((PayrollSalaryCard."Basic Pay" / PayrollVitalSetup."Monthly Working Days") / HumanResourcesSetup."Working Hours in a Day") * (Weekdays + Weekends);
        PayrollEmployeeTransaction."Temporary Transaction" := true;
        if PayrollEmployeeTransaction.Insert then begin
            OvertimeApplication.Status := OvertimeApplication.Status::Converted;
            OvertimeApplication.Modify(true);

            Message('Overtime successfully transferred to payroll');
        end;
    end;

    Procedure NotifyOvertimeApproval(OvertimeApplication: Record "Employee Overtime Application")
    var
        DocStream: InStream;
        TempBlob: Codeunit "Temp Blob";
        SenderAddress: Text[100];
        Subject: Text[250];
        SenderName: Text[100];
        Outs: OutStream;
        CompanyInfo: Record "Company Information";
        Mail: Codeunit "Email Message";
        Email: Codeunit Email;
        Body: Text;
        Emp: Record Employee;
        RecRef: RecordRef;
        CCRecipients: List of [Text];
        BCCRecipients: List of [Text];
        ToRecipients: List of [Text];
        UserSetup: Record "User Setup";
        fref: FieldRef;
    begin
        Clear(CCRecipients);
        Clear(BCCRecipients);
        Clear(ToRecipients);
        if Emp.Get(OvertimeApplication."Employee No") then begin
            Subject := '';
            Subject := StrSubstNo('%1 Overtime Approved', OvertimeApplication."No.");
            OvertimeApplication.CalcFields("Hours Worked");
            Body := 'Dear ' + Emp.FullName() + '.<br><br> Your Overtime of ' + Format(OvertimeApplication."Hours Worked") + ' hour(s) has been approved. <br><br> Please find the attachment for your reference. <br><br> This is a system generated E-mail, Please do not reply.';

            UserSetup.Reset();
            UserSetup.SetRange("Clearance Notification", true);
            if UserSetup.FindSet() then begin
                repeat
                    CCRecipients.Add(UserSetup."E-Mail");
                until UserSetup.Next() = 0;
            end;
            ToRecipients.Add(Emp."Company E-Mail");
            Clear(RecRef);

            Mail.Create(ToRecipients, Subject, Body, true, CCRecipients, BCCRecipients);
            TempBlob.CreateOutStream(Outs);
            //RecRef.GetTable(OvertimeApplication);
            recRef.Open(Database::"Employee Overtime Application");
            fref := RecRef.field(1);
            fref.setrange(OvertimeApplication."No.");
            Report.SaveAs(Report::"Overtime Summary Template", '', ReportFormat::Pdf, Outs, RecRef);
            TempBlob.CreateInStream(DocStream);
            Mail.AddAttachment(StrSubstNo('%1 Overtime Application.pdf', OvertimeApplication."No."), 'pdf', DocStream);
            if Email.Send(Mail) then begin
                recRef.Close();
                exit;
            end;

        end;

    end;

    procedure IanOnBeforeSendEmployeeForApproval(var Employee: Record Employee)
    var
        EmployeeContractDetails: Record "Employee Contract Details";
        EmployeeDonors: Record "Employee Donors";
        PayrollSalaryCard: Record "Payroll Salary Card";
    begin
        EmployeeContractDetails.Reset();
        EmployeeContractDetails.SetRange("Employee No", Employee."No.");
        EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
        if not EmployeeContractDetails.FindFirst() then
            Error('You should assign a contract to the employee before sending it for approval');

        Employee.TestField("National ID");
        Employee.TestField("Full Name");
        Employee.TestField("First Name");
        Employee.TestField("Last Name");
        Employee.TestField("KRA Number");
        Employee.TestField("SHIF Number");
        Employee.TestField("E-Mail");
        Employee.TestField("Bank Account No.");
        Employee.TestField("Employment Date");
    end;

    procedure IanGetNextPointerToMove(CurrentGrade: Code[10]; CurrentPointer: Code[10]; SequenceToMove: Integer): Code[10]
    var
        EmployeePayrollScales: Record "Employee Payroll Scales";
        SalaryScalePointers: array[3] of Record "Salary Scale Pointers";
        IsLastPointerInGrade: Boolean;
        IsLastGradeAndPointer: Boolean;
        IsAmountHigherThanLastSequence: Decimal;
        AmountInLastSequence: Decimal;
        CurrentScaleSequence: Integer;
        ScaleLastSequence: Integer;
        IsScaleLast: Boolean;
        IsPointerLast: Boolean;
        CurrentPointerSequence: Integer;
        LastPointerSequence: Integer;
        NextPointerSequenceToUse: Integer;
        NextScaleSequenceToUse: Integer;
        NextScaleToUse: Code[20];
        AmountInCurrentSequence: Decimal;
    begin
        IsScaleLast := false;
        IsPointerLast := false;

        SalaryScalePointers[1].Get(CurrentGrade, CurrentPointer);
        CurrentPointerSequence := SalaryScalePointers[1].Sequence;

        SalaryScalePointers[2].Reset();
        SalaryScalePointers[2].SetCurrentKey(Sequence);
        SalaryScalePointers[2].SetAscending(Sequence, true);
        SalaryScalePointers[2].SetRange(Scale, CurrentGrade);
        SalaryScalePointers[2].FindLast;

        LastPointerSequence := SalaryScalePointers[2].Sequence;

        if CurrentPointerSequence = LastPointerSequence then
            IsPointerLast := true;

        if IsPointerLast then
            exit(CurrentPointer);

        if not IsPointerLast then begin
            SalaryScalePointers[3].Reset();
            SalaryScalePointers[3].SetCurrentKey(Sequence);
            SalaryScalePointers[3].SetAscending(Sequence, true);
            SalaryScalePointers[3].SetRange(Scale, CurrentGrade);
            SalaryScalePointers[3].SetRange(Sequence, (CurrentPointerSequence + 1));
            SalaryScalePointers[3].findfirst();
            exit(SalaryScalePointers[3].Step);
        end;
    end;

    procedure IanConvertOvertimeToPayOnPayrollProcessing(var OvertimeApplication: Record "Employee Overtime Application")
    var
        TotalHours: Decimal;
        ResultingDays: Decimal;
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        PayrollPeriods: Record "Payroll Periods";
        PayrollVitalSetup: Record "Payroll Vital Setup";
        OvertimeLines: Record "Overtime Lines";
        DateVar: Record Date;
        Weekends: Decimal;
        Weekdays: Decimal;
        PayrollSalaryCard: Record "Payroll Salary Card";
        HumanResourcesSetup: Record "Human Resources Setup";
    begin
        PayrollPeriods.Reset();
        PayrollPeriods.SetRange(Closed, false);
        if not PayrollPeriods.FindFirst() then
            Error('No open payroll period was found');

        PayrollTransactionCode.Reset();
        PayrollTransactionCode.SetRange("Special Transactions", PayrollTransactionCode."Special Transactions"::Overtime);
        if not PayrollTransactionCode.FindFirst() then
            Error('No overtime transaction code was found');

        PayrollVitalSetup.Get;
        PayrollVitalSetup.TestField("Weekdays Multiplier");
        PayrollVitalSetup.TestField("Weekend Multiplier");
        PayrollVitalSetup.TestField("Monthly Working Days");
        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("Working Hours in a Day");
        OvertimeApplication.CalcFields("Hours Worked");



        OvertimeLines.Reset();
        OvertimeLines.SetRange("Application No", OvertimeApplication."No.");
        OvertimeLines.SetFilter("Start Time", '<>%1', 0T);
        OvertimeLines.SetFilter("End Time", '<>%1', 0T);
        OvertimeLines.SetFilter(Date, '<>%1', 0D);
        if OvertimeLines.FindSet then begin
            repeat
                DateVar.Reset();
                DateVar.SetRange("Period Start", OvertimeLines.Date);
                DateVar.SetRange("Period Type", DateVar."Period Type"::Date);
                if DateVar.FindFirst() then
                    if DateVar."Period Name" in ['Saturday', 'Sunday'] then
                        Weekends += PayrollVitalSetup."Weekend Multiplier" * OvertimeLines."Hours Worked"
                    else
                        Weekdays += PayrollVitalSetup."Weekdays Multiplier" * OvertimeLines."Hours Worked";
            until OvertimeLines.Next = 0;
        end;

        PayrollSalaryCard.Get(OvertimeApplication."Employee No");


        PayrollEmployeeTransaction.Init;
        PayrollEmployeeTransaction.Validate("Employee Code", OvertimeApplication."Employee No");
        PayrollEmployeeTransaction.Validate("Payroll Period", PayrollPeriods."Start Date");
        PayrollEmployeeTransaction."Period Month" := PayrollPeriods."Period Month";
        PayrollEmployeeTransaction."Period Year" := PayrollPeriods."Period Year";
        PayrollEmployeeTransaction.Validate("Transaction Code", PayrollTransactionCode."Transaction Code");
        PayrollEmployeeTransaction.Amount := ((PayrollSalaryCard."Basic Pay" / PayrollVitalSetup."Monthly Working Days") / HumanResourcesSetup."Working Hours in a Day") * (Weekdays + Weekends);
        PayrollEmployeeTransaction."Temporary Transaction" := true;
        if PayrollEmployeeTransaction.Insert then begin
            OvertimeApplication.Status := OvertimeApplication.Status::Converted;
            OvertimeApplication.Modify(true);
            Message('Overtime successfully transferred to payroll');
        end;
    end;

    procedure IanCheckForApprovedOvertimes(EmpNo: Code[20])
    var
        EmployeeOvertimeApplication: Record "Employee Overtime Application";
    begin
        EmployeeOvertimeApplication.Reset();
        EmployeeOvertimeApplication.SetRange(Status, EmployeeOvertimeApplication.Status::Approved);
        if EmpNo <> '' then
            EmployeeOvertimeApplication.SetRange("Employee No", EmpNo);
        if EmployeeOvertimeApplication.FindSet then begin
            repeat
                IanConvertOvertimeToPayOnPayrollProcessing(EmployeeOvertimeApplication);
            until EmployeeOvertimeApplication.Next = 0;
        end;
    end;

    procedure IanGetGrantApproverUserId(GrantCode: Code[20]): Code[50]
    var
        DonorList: Record "Donor List";
    begin
        if DonorList.Get(GrantCode) then
            exit(DonorList."Principal Investigator");
    end;

    procedure IanValidateBeneficiaryPercentageAllocation(EmployeeChangeRequest: Record "Employee Change Request")
    var
        EmployeeBeneficiariesChange: Record "Employee Beneficiaries Change";
        NonModifiedAllocation: Decimal;
        ModifiedAllocation: Decimal;
        NewAllocation: Decimal;
    begin
        if not (EmployeeChangeRequest."Nature of Change" in [EmployeeChangeRequest."Nature of Change"::Beneficiaries]) then
            exit;

        EmployeeBeneficiariesChange.Reset();
        EmployeeBeneficiariesChange.SetRange("Change No", EmployeeChangeRequest."No.");
        EmployeeBeneficiariesChange.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
        EmployeeBeneficiariesChange.SetRange(Action, EmployeeBeneficiariesChange.Action::"New Addition");
        if EmployeeBeneficiariesChange.FindSet then begin
            EmployeeBeneficiariesChange.CalcSums("New Allocation");
            NewAllocation := EmployeeBeneficiariesChange."New Allocation";
        end;

        EmployeeBeneficiariesChange.Reset();
        EmployeeBeneficiariesChange.SetRange("Change No", EmployeeChangeRequest."No.");
        EmployeeBeneficiariesChange.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
        EmployeeBeneficiariesChange.SetRange(Action, EmployeeBeneficiariesChange.Action::"Modify Allocation");
        if EmployeeBeneficiariesChange.FindSet then begin
            EmployeeBeneficiariesChange.CalcSums("New Allocation");
            ModifiedAllocation := EmployeeBeneficiariesChange."New Allocation";
        end;


        EmployeeBeneficiariesChange.Reset();
        EmployeeBeneficiariesChange.SetRange("Change No", EmployeeChangeRequest."No.");
        EmployeeBeneficiariesChange.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
        EmployeeBeneficiariesChange.SetRange(Action, EmployeeBeneficiariesChange.Action::Retain);
        if EmployeeBeneficiariesChange.FindSet then begin
            EmployeeBeneficiariesChange.CalcSums(Percentage);
            NonModifiedAllocation := EmployeeBeneficiariesChange.Percentage;
        end;

        if (ModifiedAllocation + NonModifiedAllocation + NewAllocation) <> 100 then
            Error('Your allocations does not add up to 100');
    end;

    procedure IanSendRecruitmentReminder(EmpNo: Code[20])
    var
        Employee: Record Employee;
        IansoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAddress: Text;
        Recipient: list of [Text];
        Subject: Text;
        Body: Text;
    begin
        if Employee.Get(EmpNo) then begin
            Recipient.Add(Employee."Company E-Mail");
            Subject := 'Shortlisting Process';
            Body := 'Dear ' + Format(Employee."Last Name") +
                  '<br><br>This is to remind you to fast track on the shortlisting process you were selected for ' +
                  ' <br>Kindly log in to your ESS and complete the process ' +
                  '<br><br>Regards<br>Human Resources';
            IansoftFactory.IanSendEmailWithoutAttachement(Recipient, Subject, Body);
        end;
    end;

    procedure IanGetSupervisorForJob(ReqID: Code[20]): Code[20]
    var
        JobRequisition: Record "Job Requisition";
        HRJobs: Record "HR Jobs";
    begin
        JobRequisition.Get(ReqID);
        HRJobs.Reset();
        HRJobs.Get(JobRequisition."Job Id");
        HRJobs.TestField("Supervisor/Manager");
        exit(HRJobs."Supervisor/Manager");
    end;

    procedure IanGetHODForJob(ReqID: Code[20]): Code[20]
    var
        JobRequisition: Record "Job Requisition";
        HRJobs: Record "HR Jobs";
        UserSetup: Record "User Setup";
    begin
        JobRequisition.Get(ReqID);
        UserSetup.Reset();
        UserSetup.SetRange("Head of Department", JobRequisition."Global Dimension 1 Code");
        UserSetup.findfirst();
        UserSetup.TestField("Employee No.");
        exit(UserSetup."Employee No.");
    end;

    procedure IanSentEmailToSelectedReceivers(var MailHeader: Record "Mail Header")
    var
        MailLines: Record "Mail Lines";
        SenderName: Text;
        SenderAddress: Text;
        Recipient: list of [Text];
        SubjectVar: Text;
        Body: Text;
        ProgressWindow: Dialog;
        Mail: Codeunit "Email Message";
        Email: Codeunit Email;
        RecepientText: Text;
    begin
        MailLines.Reset();
        MailLines.SetRange("Header No", MailHeader.No);
        MailLines.SetFilter("Employee No", '<>%1', '');
        MailLines.SetFilter("Company E-Mail", '<>%1', '');
        MailLines.SetRange(Sent, false);
        MailLines.SetCurrentKey("Employee No");
        MailLines.SetAscending("Employee No", true);
        if MailLines.FindSet then begin
            ProgressWindow.Open('Sending mail to employee : #########1################### \ Email : ########2#########################');
            repeat
                Clear(Recipient);
                RecepientText := '';
                ProgressWindow.Update(1, MailLines."First Name");
                ProgressWindow.Update(2, MailLines."Company E-Mail");
                MailHeader.Subject := MailHeader.Subject;
                Recipient.Add(MailLines."Company E-Mail");
                RecepientText := MailLines."Company E-Mail";
                Body := MailHeader."Mail Body";
                Body := StrSubstNo(Body, MailLines."First Name");
                if RecepientText <> '' then begin
                    Mail.Create(RecepientText, MailHeader.Subject, Body, true);
                    //IanSendEmailWithoutAttachment(Recipient, MailHeader.Subject, Body);
                    if Email.Send(Mail) then begin
                        MailLines.Sent := true;
                        MailLines.Modify;
                    end;
                end;

            // Commit;
            until MailLines.Next = 0;
        end;
    end;

    local procedure FnGetSenderFromEmployeeNo(EmpNo: code[70]): Code[70]
    var
        UserSetUp: Record "User Setup";
    begin
        UserSetUp.Reset();
        UserSetUp.SetRange("Employee No.", EmpNo);
        UserSetUp.FindFirst();
        exit(UserSetUp."User ID");
    end;


    local procedure FnGetEmpNoFromUserID(UserIDVar: code[70]): Code[70]
    var
        UserSetUp: Record "User Setup";
    begin
        UserSetUp.Reset();
        UserSetUp.SetRange("User ID", UserIDVar);
        UserSetUp.FindFirst();
        exit(UserSetUp."Employee No.");
    end;

    procedure CheckCommentBeforeRejecting(RecordID: RecordID;
    DocNo: Code[20])
    var
        ApprovalEntry: Record "Approval Entry";
    begin
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Table ID", RecordID.TableNo);
        ApprovalEntry.SetRange("Document No.", DocNo);
        ApprovalEntry.SetRange("Approver ID", UserId);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        ApprovalEntry.SetRange(Comment, false);
        if ApprovalEntry.FindFirst() then Error('Please comment first before rejecting');
    end;

    procedure GetRecordApprover(RecordID: RecordID): Code[50]
    var
        ApprovalEntry: Record "Approval Entry";
    begin
        ApprovalEntry.SetRange("Table ID", RecordID.TableNo);
        ApprovalEntry.SetRange("Record ID to Approve", RecordID);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Open);
        ApprovalEntry.SetRange("Related to Change", false);
        if ApprovalEntry.FindFirst() then begin
            exit(ApprovalEntry."Approver ID");
        end;
    end;

    procedure GenerateESSWorkflowUserGroupMember(var WorkflowUserGroup: Record "Workflow User Group")
    var
        WorkflowUserGroupMemberESS: Record "Workflow User Group Member ESS";
        Employee: Record Employee;
        ProgressWindow: Dialog;
        UserSetup: Record "User Setup";
    begin
        WorkflowUserGroupMemberESS.Reset();
        WorkflowUserGroupMemberESS.SetRange("Workflow User Group Code", WorkflowUserGroup.Code);
        if WorkflowUserGroupMemberESS.FindFirst() then
            WorkflowUserGroupMemberESS.DeleteAll;
        Employee.Reset();
        Employee.SetFilter(Status, '=%1|=%2', Employee."Employee Status"::Active, Employee."Employee Status"::OnLeave);
        Employee.SetFilter("Manager No.", '<>%1', '');
        Employee.SetFilter("Supervisor Two", '<>%1', '');
        if Employee.FindFirst() then begin
            ProgressWindow.Open('Processing for Employee : #1##############');
            repeat
                UserSetup.Reset();
                UserSetup.SetRange("Employee No.", Employee."No.");
                if UserSetup.FindFirst() then begin
                    ProgressWindow.Update(1, Employee.FullName);
                    WorkflowUserGroupMemberESS.Init;
                    WorkflowUserGroupMemberESS.Validate("Workflow User Group Code", WorkflowUserGroup.Code);
                    WorkflowUserGroupMemberESS.Validate("Sender No.", Employee."No.");
                    WorkflowUserGroupMemberESS.Validate("Approver No.", Employee."Manager No.");
                    WorkflowUserGroupMemberESS."Sequence No." := 1;
                    WorkflowUserGroupMemberESS.Insert;
                    if Employee."Manager No." <> Employee."Supervisor Two" then begin
                        WorkflowUserGroupMemberESS.Init;
                        WorkflowUserGroupMemberESS.Validate("Workflow User Group Code", WorkflowUserGroup.Code);
                        WorkflowUserGroupMemberESS.Validate("Sender No.", Employee."No.");
                        WorkflowUserGroupMemberESS.Validate("Approver No.", Employee."Supervisor Two");
                        WorkflowUserGroupMemberESS."Sequence No." := 2;
                        WorkflowUserGroupMemberESS.Insert;
                    end;
                end;
            until Employee.Next = 0;
            ProgressWindow.Close();
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnAfterCreateApprReqForApprTypeWorkflowUserGroup', '', true, true)]
    local procedure CreateApprReqForApprTypeWorkflowUserGroup(WorkflowStepArgument: Record "Workflow Step Argument";
    ApprovalEntryArgument: Record "Approval Entry")
    var
        UserSetup: array[3] of Record "User Setup";
        UserIdNotInSetupErr: Label '%1 User has not been Setup ';
        WorkflowUserGroupMember: Record "Workflow User Group Member";
        SequenceNo: Integer;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        SenderEmployeeNo: Code[20];
        WorkflowUserGroupMemberESS: Record "Workflow User Group Member ESS";
        CustomUserGroupMember: Record "Workflow User Group Member";
        ApprovalEntry: Record "Approval Entry";
    begin
        //SequenceNo := ApprovalsMgmt.GetLastSequenceNo(ApprovalEntryArgument);   
        ApprovalEntry.Reset();
        ApprovalEntry.SetRange("Table ID", ApprovalEntryArgument."Table ID");
        ApprovalEntry.SetRange("Document Type", ApprovalEntryArgument."Document Type");
        ApprovalEntry.SetRange("Document No.", ApprovalEntryArgument."Document No.");
        ApprovalEntry.SetFilter(Status, '%1|%2|%3', ApprovalEntry.Status::Open, ApprovalEntry.Status::Created, ApprovalEntry.Status::Approved);
        ApprovalEntry.DeleteAll(true);
        if IanIsWebServiceUser(USERID) then begin
            SenderEmployeeNo := GetEmployeeNoFromTable(ApprovalEntryArgument."Table ID", ApprovalEntryArgument."Document No.");
            if SenderEmployeeNo = '' then Error('Employee No Must have a Value');
            
            WorkflowUserGroupMemberESS.Reset();
            WorkflowUserGroupMemberESS.SETCURRENTKEY("Workflow User Group Code", "Sequence No.");
            WorkflowUserGroupMemberESS.SETRANGE("Workflow User Group Code", WorkflowStepArgument."Workflow User Group Code");
            WorkflowUserGroupMemberESS.SETRANGE("Sender No.", SenderEmployeeNo);
            IF NOT WorkflowUserGroupMemberESS.FINDSET THEN
                ERROR('No workflow setup for the user ESS' + WorkflowUserGroupMemberESS.GetFilters)
            else
                repeat
                    if WorkflowUserGroupMemberESS."Approver No." <> '' then
                    CreateApprovalEntry(ApprovalEntryArgument, WorkflowUserGroupMemberESS."Sequence No.", GetUserId(WorkflowUserGroupMemberESS."Sender No."), GetUserId(WorkflowUserGroupMemberESS."Approver No."), WorkflowStepArgument, SenderEmployeeNo, WorkflowUserGroupMemberESS."Approver No.");
                until WorkflowUserGroupMemberESS.Next = 0;
        end;
        if not IanIsWebServiceUser(USERID) then begin
            begin
                CustomUserGroupMember.Reset();
                CustomUserGroupMember.SETCURRENTKEY("Workflow User Group Code", "Sequence No.");
                CustomUserGroupMember.SETRANGE("Workflow User Group Code", WorkflowStepArgument."Workflow User Group Code");
                //CustomUserGroupMember.SETRANGE("User Name", UserId);
                IF NOT CustomUserGroupMember.FINDSET THEN ERROR('No workflow setup for the user N/ESS ' + CustomUserGroupMember.GetFilters);
                repeat
                    CreateApprovalEntry(ApprovalEntryArgument, CustomUserGroupMember."Sequence No.", UserId, CustomUserGroupMember."User Name", WorkflowStepArgument, SenderEmployeeNo, '');
                until CustomUserGroupMember.Next = 0;
            end;
        end;
    end;

    local procedure CreateApprovalEntry(ApprovalEntryArgument: Record "Approval Entry"; SequenceNo: Integer; SenderUsername: Code[50]; ApproverUsername: Code[50]; WorkflowStepArgument: Record "Workflow Step Argument"; EmpNo: Code[20]; ApproverNo: code[20])
    var
        ApprovalEntry: Record "Approval Entry";
    begin
        ApprovalEntry."Table ID" := ApprovalEntryArgument."Table ID";
        ApprovalEntry."Document Type" := ApprovalEntryArgument."Document Type";
        ApprovalEntry."Document No." := ApprovalEntryArgument."Document No.";
        ApprovalEntry."Salespers./Purch. Code" := ApprovalEntryArgument."Salespers./Purch. Code";
        ApprovalEntry."Sequence No." := SequenceNo;
        ApprovalEntry."Sender ID" := SenderUsername;
        ApprovalEntry.Amount := ApprovalEntryArgument.Amount;
        ApprovalEntry."Amount (LCY)" := ApprovalEntryArgument."Amount (LCY)";
        ApprovalEntry."Currency Code" := ApprovalEntryArgument."Currency Code";
        ApprovalEntry."Approver ID" := ApproverUsername;
        ApprovalEntry."Workflow Step Instance ID" := ApprovalEntryArgument."Workflow Step Instance ID";
        ApprovalEntry.Validate("Approver No", ApproverNo);
        ApprovalEntry.Validate("Sender No", EmpNo);
        if ApproverUsername = UserId then
            ApprovalEntry.Validate(Status, ApprovalEntry.Status::Approved)
        else
            ApprovalEntry.Validate(Status, ApprovalEntry.Status::Created);
        ApprovalEntry."Date-Time Sent for Approval" := CreateDateTime(Today, Time);
        ApprovalEntry."Last Date-Time Modified" := CreateDateTime(Today, Time);
        ApprovalEntry."Last Modified By User ID" := UserId;
        ApprovalEntry."Due Date" := CalcDate(WorkflowStepArgument."Due Date Formula", Today);
        case WorkflowStepArgument."Delegate After" of
            WorkflowStepArgument."Delegate After"::Never:
                Evaluate(ApprovalEntry."Delegation Date Formula", '');
            WorkflowStepArgument."Delegate After"::"1 day":
                Evaluate(ApprovalEntry."Delegation Date Formula", '<1D>');
            WorkflowStepArgument."Delegate After"::"2 days":
                Evaluate(ApprovalEntry."Delegation Date Formula", '<2D>');
            WorkflowStepArgument."Delegate After"::"5 days":
                Evaluate(ApprovalEntry."Delegation Date Formula", '<5D>');
            else
                Evaluate(ApprovalEntry."Delegation Date Formula", '');
        end;
        ApprovalEntry."Available Credit Limit (LCY)" := ApprovalEntryArgument."Available Credit Limit (LCY)";
        SetApproverType(WorkflowStepArgument, ApprovalEntry);
        SetLimitType(WorkflowStepArgument, ApprovalEntry);
        ApprovalEntry."Record ID to Approve" := ApprovalEntryArgument."Record ID to Approve";
        ApprovalEntry."Approval Code" := ApprovalEntryArgument."Approval Code";
        ApprovalEntry.Validate("Approver No",GetEmployeeNo(ApproverUsername));
        OnBeforeApprovalEntryInsert(ApprovalEntry, ApprovalEntryArgument);
        ApprovalEntry.Insert(true);
    end;

    local procedure SetApproverType(WorkflowStepArgument: Record "Workflow Step Argument";
    var ApprovalEntry: Record "Approval Entry")
    begin
        case WorkflowStepArgument."Approver Type" of
            WorkflowStepArgument."Approver Type"::"Salesperson/Purchaser":
                ApprovalEntry."Approval Type" := ApprovalEntry."Approval Type"::"Sales Pers./Purchaser";
            WorkflowStepArgument."Approver Type"::Approver:
                ApprovalEntry."Approval Type" := ApprovalEntry."Approval Type"::Approver;
            WorkflowStepArgument."Approver Type"::"Workflow User Group":
                ApprovalEntry."Approval Type" := ApprovalEntry."Approval Type"::"Workflow User Group";
        end;
        OnAfterSetApproverType(WorkflowStepArgument, ApprovalEntry);
    end;

    local procedure SetLimitType(WorkflowStepArgument: Record "Workflow Step Argument";
    var ApprovalEntry: Record "Approval Entry")
    begin
        case WorkflowStepArgument."Approver Limit Type" of
            WorkflowStepArgument."Approver Limit Type"::"Approver Chain", WorkflowStepArgument."Approver Limit Type"::"First Qualified Approver":
                ApprovalEntry."Limit Type" := ApprovalEntry."Limit Type"::"Approval Limits";
            WorkflowStepArgument."Approver Limit Type"::"Direct Approver":
                ApprovalEntry."Limit Type" := ApprovalEntry."Limit Type"::"No Limits";
            WorkflowStepArgument."Approver Limit Type"::"Specific Approver":
                ApprovalEntry."Limit Type" := ApprovalEntry."Limit Type"::"No Limits";
        end;
        if ApprovalEntry."Approval Type" = ApprovalEntry."Approval Type"::"Workflow User Group" then ApprovalEntry."Limit Type" := ApprovalEntry."Limit Type"::"No Limits";
    end;

    procedure GetEmployeeNoFromTable(TableID: Integer; "DocumentNo.": Code[20]): Code[50]
    var
        RequestHeader: Record "Request Header";
        LeaveApp: Record "Leave Application";
        TrainingApp: Record "Training Application";
        TrainingNeeds: Record "Training Need";
        LeavePlan: Record "Leave Plan";
        Appraisal: Record "Appraisal Header";
        HRJobs: Record "HR Jobs";
        JobRequisition: Record "Job Requisition";
        EmployeeChange: Record "Employee Change Request";
        LeaveRecall: Record "Leave Recall";
        EmployeeExit: Record "Employee Exit";
        PayrollPeriod: Record "Payroll Periods";
        EmployeeOvertime: Record "Employee Overtime Application";
        TrainingNeed: Record "Training Need";
        GroupTraining: Record "Group Training Header";
    begin
        case TableID of
            DATABASE::"Request Header":
                begin
                    if RequestHeader.Get("DocumentNo.") then exit(RequestHeader."Employee No.");
                end;
            DATABASE::"Leave Plan":
                begin
                    if LeavePlan.Get("DocumentNo.") then exit(LeavePlan."Employee No.");
                end;
            DATABASE::"Leave Application":
                begin
                    if LeaveApp.Get("DocumentNo.") then exit(LeaveApp."Employee No");
                end;
            DATABASE::"Leave Recall":
                begin
                    if LeaveRecall.Get("DocumentNo.") then 
                    exit(LeaveRecall."Supervisor Code");
                end;
            DATABASE::"Training Application":
                begin
                    if TrainingApp.Get("DocumentNo.") then exit(TrainingApp."Employee No");
                end;
            DATABASE::"Training Need":
                begin
                    if TrainingNeeds.Get("DocumentNo.") then exit(TrainingNeeds."Employee No");
                end;
            DATABASE::"Appraisal Header":
                begin
                    if Appraisal.Get("DocumentNo.") then exit(Appraisal."Employee No");
                end;
            DATABASE::"HR Jobs":
                begin
                    if HRJobs.Get("DocumentNo.") then exit(GetUserEmployeeNo(HRJobs."Created By"));
                end;
            DATABASE::"Job Requisition":
                begin
                    if JobRequisition.Get("DocumentNo.") then exit(JobRequisition."Employee No");
                end;
            DATABASE::"Employee Change Request":
                begin
                    if EmployeeChange.Get("DocumentNo.") then begin
                        if EmployeeChange."Nature of Change" in [EmployeeChange."Nature of Change"::"Contract Renewal", EmployeeChange."Nature of Change"::"Asset Assignment"] then
                            exit(EmployeeChange."Created By")
                        else
                            exit(EmployeeChange."Employee No");
                    end;
                end;
            DATABASE::"Employee Exit":
                begin
                    if EmployeeExit.Get("DocumentNo.") then exit(EmployeeExit."Employee No");
                end;
            Database::"Employee Overtime Application":
                begin
                    if EmployeeOvertime.Get("DocumentNo.") then
                        exit(EmployeeOvertime."Employee No");
                end;
            Database::"Training Need":
            begin
                if TrainingNeed.Get("DocumentNo.") then
                    exit(TrainingNeed."Employee No");
            end;
            Database::"Group Training Header":
                begin
                    if GroupTraining.Get("DocumentNo.") then exit(GroupTraining."Employee No");
                end;
        end;
    end;

    local procedure GetUserEmployeeNo(var UserID: Code[50]): Code[20]
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserID);
        exit(UserSetup."Employee No.");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeApprovalEntryInsert(var ApprovalEntry: Record "Approval Entry";
    ApprovalEntryArgument: Record "Approval Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetApproverType(WorkflowStepArgument: Record "Workflow Step Argument";
    var ApprovalEntry: Record "Approval Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetLimitType(WorkflowStepArgument: Record "Workflow Step Argument";
    var ApprovalEntry: Record "Approval Entry")
    begin
    end;
    /*****Show approvals to all users**/
    [EventSubscriber(ObjectType::Table, Database::"Approval Entry", 'OnBeforeMarkAllWhereUserisApproverOrSender', '', false, false)]

    local procedure OnBeforeMarkAllWhereUserisApproverOrSender(var ApprovalEntry: Record "Approval Entry"; var IsHandled: Boolean)
    begin
        Ishandled := true;
    end;

    procedure GetApprovers(RecID: RecordId; var Approver: array[8] of Text[100]; var Title: array[8] of Text[100]; var Caption: array[8] of Text[100]; var ApprovalDateTime: array[8] of DateTime; var UserSetup: array[5] of Record "User Setup")
    var
        ApprovalEntry: Record "Approval Entry";
        FormatAddr: Codeunit "Format Address";
        Emp: Record Employee;
        AppUserSetup: Record "User Setup";
        EmpNo: Code[20];
        HRJobs: Record "HR Jobs";
    begin
        ApprovalEntry.Reset();
        ApprovalEntry.SetCurrentKey("Sequence No.");
        ApprovalEntry.SetAscending("Sequence No.", true);
        ApprovalEntry.SetRange("Record ID to Approve", RecID);
        ApprovalEntry.SetRange(Status, ApprovalEntry.Status::Approved);
        if ApprovalEntry.FindSet() then begin
            repeat
                EmpNo := '';
                //   if ApprovalEntry."Last Modified By User ID" = ApprovalEntry."Approver ID" then begin
                if ApprovalEntry."Sequence No." = 1 then begin
                    if AppUserSetup.Get(ApprovalEntry."Approver ID") then begin
                        EmpNo := AppUserSetup."Employee No.";
                        UserSetup[1].Get(ApprovalEntry."Approver ID");
                        UserSetup[1].CalcFields("User Signature");
                    end else begin
                        EmpNo := ApprovalEntry."Approver ID";
                    end;
                    if Emp.Get(EmpNo) then begin
                        Approver[1] := Emp.FullName();
                        if HRJobs.Get(Emp."Job Title") then
                            Title[1] := HRJobs."Job Description";
                        Caption[1] := 'Checked By';
                        ApprovalDateTime[1] := ApprovalEntry."Last Date-Time Modified";
                    end;
                end;
                if ApprovalEntry."Sequence No." = 2 then begin
                    if AppUserSetup.Get(ApprovalEntry."Approver ID") then begin
                        EmpNo := AppUserSetup."Employee No.";
                        UserSetup[2].Get(ApprovalEntry."Approver ID");
                        UserSetup[2].CalcFields("User Signature");
                    end else begin
                        EmpNo := ApprovalEntry."Approver ID";
                    end;
                    if Emp.Get(EmpNo) then begin
                        Approver[2] := Emp.FullName();
                        if HRJobs.Get(Emp."Job Title") then
                            Title[2] := HRJobs."Job Description";
                        Caption[2] := 'Approved By';
                        ApprovalDateTime[2] := ApprovalEntry."Last Date-Time Modified";
                    end;
                end;
                if ApprovalEntry."Sequence No." = 3 then begin
                    if AppUserSetup.Get(ApprovalEntry."Approver ID") then begin
                        EmpNo := AppUserSetup."Employee No.";
                        UserSetup[3].Get(ApprovalEntry."Approver ID");
                        UserSetup[3].CalcFields("User Signature");
                    end else begin
                        EmpNo := ApprovalEntry."Approver ID";
                    end;
                    if Emp.Get(EmpNo) then begin
                        Approver[3] := Emp.FullName();
                        if HRJobs.Get(Emp."Job Title") then
                            Title[3] := HRJobs."Job Description";
                        Caption[3] := 'Approved By';
                        ApprovalDateTime[3] := ApprovalEntry."Last Date-Time Modified";
                    end;
                end;
                if ApprovalEntry."Sequence No." = 4 then begin
                    if AppUserSetup.Get(ApprovalEntry."Approver ID") then begin
                        EmpNo := AppUserSetup."Employee No.";
                        UserSetup[4].Get(ApprovalEntry."Approver ID");
                        UserSetup[4].CalcFields("User Signature");
                    end else begin
                        EmpNo := ApprovalEntry."Approver ID";
                    end;
                    if Emp.Get(EmpNo) then begin
                        Approver[4] := Emp.FullName();
                        if HRJobs.Get(Emp."Job Title") then
                            Title[4] := HRJobs."Job Description";
                        Caption[4] := 'Approved By';
                        ApprovalDateTime[4] := ApprovalEntry."Last Date-Time Modified";
                    end;
                end;
                if ApprovalEntry."Sequence No." = 5 then begin
                    if AppUserSetup.Get(ApprovalEntry."Approver ID") then begin
                        EmpNo := AppUserSetup."Employee No.";
                        UserSetup[5].Get(ApprovalEntry."Approver ID");
                        UserSetup[5].CalcFields("User Signature");
                    end else begin
                        EmpNo := ApprovalEntry."Approver ID";
                    end;
                    if Emp.Get(EmpNo) then begin
                        Approver[5] := Emp.FullName();
                        if HRJobs.Get(Emp."Job Title") then
                            Title[5] := HRJobs."Job Description";
                        Caption[5] := 'Approved By';
                        ApprovalDateTime[5] := ApprovalEntry."Last Date-Time Modified";
                    end;
                end;
                if ApprovalEntry."Sequence No." = 6 then begin
                    if AppUserSetup.Get(ApprovalEntry."Approver ID") then begin
                        EmpNo := AppUserSetup."Employee No.";
                        UserSetup[6].Get(ApprovalEntry."Approver ID");
                        UserSetup[6].CalcFields("User Signature");
                    end else begin
                        EmpNo := ApprovalEntry."Approver ID";
                    end;
                    if Emp.Get(EmpNo) then begin
                        Approver[6] := Emp.FullName();
                        if HRJobs.Get(Emp."Job Title") then
                            Title[6] := HRJobs."Job Description";
                        Caption[6] := 'Approved By';
                        ApprovalDateTime[6] := ApprovalEntry."Last Date-Time Modified";
                    end;
                end;
            // end;
            until ApprovalEntry.Next() = 0;
        end;
    end;


    local procedure GetGrantAccountant(GrantNo: Code[50]): Code[50]
    var
        DonorList: Record "Donor List";
        Emp: Record Employee;
        UserSetup: Record "User Setup";
    begin
        DonorList.Get(GrantNo);
            if UserSetup.get(DonorList."Grant Accountant") then
                exit(DonorList."Grant Accountant");
    end;
    local Procedure GetGrantPrincipalInvestigator(GrantNo: Code[50]): Code[50]
    var
        DonorList: Record "Donor List";
        Emp: Record Employee;
        UserSetup: Record "User Setup";
    begin
        DonorList.Get(GrantNo);
            if UserSetup.get(DonorList."Principal Investigator") then
                exit(DonorList."Principal Investigator");
    end;

    procedure GetUserId(EmpNo: Code[20]): Code[50]
    var
        UserSetup: Record "User Setup";
        Emp: Record Employee;
    begin
        Emp.Get(EmpNo);
        UserSetup.Reset();
        UserSetup.SetRange("Employee No.", EmpNo);
        if UserSetup.FindFirst() then
            exit(UserSetup."User ID")
        else
            Error('Could not find User for Employee %1, %2', EmpNo, Emp.FullName());
    end;

    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendJobRequisitionForApproval', '', false, false)]
    procedure CheckJobRequisitionDonors(var JobRequisition: Record "Job Requisition")
    var
        Donors: Record "Requisition Donors";
    begin
        Donors.Reset();
        Donors.SetRange("Requisition No", JobRequisition."Requisition No");
        if Donors.FindSet() then begin
            Donors.CalcSums(Percentage);
            If Donors.Percentage < 100 then
                Error('Job Requisition Donors must add up to 100%');
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendEmployeeChangeRequestForApproval', '', false, false)]
    procedure CheckGrantPercentage(EmployeeChangeRequest: Record "Employee Change Request")
    var
    NewEmployeeDonors: Record "New Employee Donors";
    EmployeeDonors: Record "Employee Donors";
    begin
        case EmployeeChangeRequest."Nature of Change" of
            EmployeeChangeRequest."Nature of Change"::"Contract Renewal":
                begin
                    EmployeeDonors.Reset();
                    EmployeeDonors.SetRange("Employee No", EmployeeChangeRequest."Employee No");
                    EmployeeDonors.SetRange("Contract Code",EmployeeChangeRequest."No.");
                   // EmployeeDonors.SETFILTER("Donor Code", '<>%1', EmployeeDonors."Donor Code");
                    EmployeeDonors.SetRange("Future Grant",true);
                    if EmployeeDonors.FindSet() then begin
                        EmployeeDonors.CalcSums(Percentage);
                        if EmployeeDonors.Percentage <> 100 then
                        Error('Grants should add up to 100 percent');   
                    end;
                    EmployeeDonors.Reset();
                    EmployeeDonors.SetRange("Employee No", EmployeeChangeRequest."Employee No");
                    EmployeeDonors.SetRange("Contract Code",EmployeeChangeRequest."No.");
                    //EmployeeDonors.SETFILTER("Donor Code", '<>%1', EmployeeDonors."Donor Code");
                    EmployeeDonors.SetRange("Future Grant",false);
                    if EmployeeDonors.FindSet() then begin
                        EmployeeDonors.CalcSums(Percentage);
                        if EmployeeDonors.Percentage <> 100 then
                        Error('Grants should add up to 100 percent');   
                    end;
                end;
            EmployeeChangeRequest."Nature of Change"::"New Contract":
                begin
                    NewEmployeeDonors.Reset();
                    NewEmployeeDonors.SetRange("Employee No", EmployeeChangeRequest."Employee No");
                    NewEmployeeDonors.SetRange("Contract Code",EmployeeChangeRequest."No.");
                    //NewEmployeeDonors.SETFILTER("Donor Code", '<>%1', NewEmployeeDonors."Donor Code");
                    NewEmployeeDonors.SetRange("Future Grant",true);
                    if NewEmployeeDonors.FindSet() then begin
                        NewEmployeeDonors.CalcSums(Percentage);
                        if NewEmployeeDonors.Percentage <> 100 then
                        Error('Grants should add up to 100 percent');   
                    end;
                    NewEmployeeDonors.Reset();
                    NewEmployeeDonors.SetRange("Employee No", EmployeeChangeRequest."Employee No");
                    NewEmployeeDonors.SetRange("Contract Code",EmployeeChangeRequest."No.");
                   // NewEmployeeDonors.SETFILTER("Donor Code", '<>%1', NewEmployeeDonors."Donor Code");
                    NewEmployeeDonors.SetRange("Future Grant",false);
                    if NewEmployeeDonors.FindSet() then begin
                        NewEmployeeDonors.CalcSums(Percentage);
                        if NewEmployeeDonors.Percentage <> 100 then
                        Error('Grants should add up to 100 percent');   
                    end;
                end;
        end;
    end;
     local Procedure GetEmployeeNo("User Id": Code[50]):code[20]
    var
    UserSetup: Record "User Setup";
    begin
        if UserSetup.Get("User Id") then
            exit(UserSetup."Employee No.");
    end;

    Procedure GetHRMailFooter(Automated: Boolean):Text
    var
    CompanyInfo: Record "Company Information";
    footer: Text;
    begin
        footer :='';
        footer := '<br>Kind Regards,<br> Human Resources Department <br><br>';
        if CompanyInfo.Get() then begin
            footer += CompanyInfo.Name + '<br>';
            if CompanyInfo.Address <> '' then
                footer += CompanyInfo.Address + '<br>';
            if CompanyInfo."Address 2" <> '' then
                footer += CompanyInfo."Address 2" + '<br>';
            if CompanyInfo.City <> '' then
                footer += CompanyInfo.City + '<br>';
            if CompanyInfo."Telephone No." <> '' then
                footer +='Tel: '+CompanyInfo."Telephone No." + '<br>';
            if (CompanyInfo."Phone No." <> '') and (CompanyInfo."Phone No. 2" <> '') then
                footer += 'Mobile: '+ CompanyInfo."Phone No." + ' ; ' + CompanyInfo."Phone No. 2" + '<br>';
            if (CompanyInfo."Phone No." <> '') and (CompanyInfo."Phone No. 2" = '' ) then
                footer += 'Mobile: '+ CompanyInfo."Phone No." + '<br>';
            if CompanyInfo."E-Mail" <> '' then
                footer += 'Email: '+ CompanyInfo."E-Mail" + '<br>';
            // if CompanyInfo."Home Page" <> '' then
            //     footer += 'Website: ' + CompanyInfo."Home Page";
        end;
        if Automated then
        footer += '<br><i> This is an automated email. Please do not reply to this email</i>.';
            exit(footer);
    end;
    procedure FormatDateWithOrdinal(MyDate: Date): Text
    var
        Day: Integer;
        Month: Text;
        Year: Integer;
        OrdinalSuffix: Text;
    begin
        Day := Date2DMY(MyDate, 1);
        Month := Format(MyDate, 0, '<Month Text>');
        Year := Date2DMY(MyDate, 3);
        OrdinalSuffix := GetOrdinalSuffix(Day);
        exit(StrSubstNo('%1%2 %3 %4', Day, OrdinalSuffix, Month, Year));
    end;

    procedure GetOrdinalSuffix(Day: Integer): Text
    begin
        case Day of
            1, 21, 31:
                exit('st');
            2, 22:
                exit('nd');
            3, 23:
                exit('rd');
            else
                exit('th');
        end;
    end;
    procedure IsNonWorkingDay(DateToCheck: Date; "Includes Holidays": Boolean; "Includes Saturday": Boolean; "Includes Sunday": Boolean): Boolean
    var
        CompanyInformation: Record "Company Information";
        CalendarMgmt: Codeunit "Calendar Management";
        IsNonworking: Boolean;
        CustomizedCalendarChange: Record "Customized Calendar Change";
    begin
        CompanyInformation.Get();
        CompanyInformation.TestField("Base Calendar Code");
        CalendarMgmt.SetSource(CompanyInformation, CustomizedCalendarChange);
        IsNonworking := CalendarMgmt.IsNonworkingDay(DateToCheck, CustomizedCalendarChange);
        if IsNonworking then begin
            if (not "Includes Saturday") and (GetDay(DateToCheck)=6) then
                exit(true);
            if (not "Includes Sunday") and (GetDay(DateToCheck)=7) then
                exit(true);
            if (not "Includes Holidays") then// and (TempCustomizedCalEntry."Recurring System" = TempCustomizedCalEntry."Recurring System"::"Annual Recurring") then
                exit(true);
        end;
        exit(false);
    end;

    procedure IsHoliDay(DateToCheck: Date): Boolean
    var
        CompanyInformation: Record "Company Information";
        CalendarMgmt: Codeunit "Calendar Management";
        IsNonworking: Boolean;
        CustomizedCalendarChange: Record "Customized Calendar Change";
    begin
        CompanyInformation.Get();
        CompanyInformation.TestField("Base Calendar Code");
        CalendarMgmt.SetSource(CompanyInformation, CustomizedCalendarChange);
        IsNonworking := CalendarMgmt.IsNonworkingDay(DateToCheck, CustomizedCalendarChange);
        if IsNonworking then begin
            if (GetDay(DateToCheck) = 6) then
                exit(false);
            if (GetDay(DateToCheck) = 7) then
                exit(false);
            exit(true);
        end;
        exit(false);
    end;

    Procedure GetHolidays(StartDate: Date; EndDate: Date): Integer
    var
        DateTable: Record Date;
        Holidays: Integer;
        CurrDate: Date;
    begin
        Holidays := 0;
        if StartDate = 0D then
        exit(0);
        if EndDate = 0D then
        exit(0);
        CurrDate := StartDate;
        while CurrDate <= EndDate do begin
            if IsHoliDay(CurrDate) then
                Holidays += 1;
            CurrDate := CurrDate + 1;
        end;
    end;

    procedure GetDay(DateToCheck: Date) Day: Integer
    var
    DateTable: Record Date;
    begin
        DateTable.SetRange("Period Type", DateTable."Period Type"::Date);
            DateTable.SetRange("Period Start", DateToCheck);
            if DateTable.FindFirst() then
                Day := DateTable."Period No.";
    end;
     Procedure BaseCalendarRemoveNonWorkingDays("Start Date": Date; "End Date": Date; "Includes Holidays": Boolean; "Includes Saturday": Boolean; "Includes Sunday": Boolean) "No. of Days": Decimal
    var
        HumanResSetup: Record "Human Resources Setup";
        Weekend: Decimal;
        Holidays: Decimal;
        Saturdays: Decimal;
        Sundays: Decimal;
        FromDate: Date;
        ToDate: Date;
        TotalDays: Decimal;
        DaysCount: Decimal;
        CompanyInformation: Record "Company Information";
        DateToCheck: Date;
    begin
        DaysCount := 0;
        DateToCheck := "Start Date";
        while DateToCheck < "End Date" do begin
            if IsNonWorkingDay(DateToCheck, "Includes Holidays", "Includes Saturday", "Includes Sunday") then
                "No. of Days" := "No. of Days" + 1;
            DateToCheck := DateToCheck + 1;
        end;
        exit("No. of Days");
    end;
    

    Procedure GetEmployeeManager(EmpNo: Code[20]): Code[20]
    var
        Emp: Record Employee;
    begin
        Emp.Get(EmpNo);
        exit(Emp."Manager No.");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::GenJnlManagement, 'OnBeforeRunTemplateJournalPage', '', false, false)]
    local procedure OnBeforeRunTemplateJournalPage(var GenJnlTemplate: Record "Gen. Journal Template"; var GenJnlLine: Record "Gen. Journal Line"; OpenFromBatch: Boolean; var IsHandled: Boolean)
    var

    begin
        OpenFromBatch := true;
        GenJnlLine.FilterGroup := 2;
        GenJnlLine.SetRange("Journal Template Name", GenJnlTemplate.Name);
        GenJnlLine.FilterGroup := 0;
        if OpenFromBatch then begin
            GenJnlLine."Journal Template Name" := '';
            PAGE.Run(GenJnlTemplate."Page ID", GenJnlLine);
        end;
        IsHandled := true;
    end;

    procedure DateFormulaToDays(DateFormula: DateFormula): Decimal
    var
        Days: Decimal;
        TextFormula: Text;
        StartPos: Integer;
        EndPos: Integer;
        FormulaValue: Text;
        FormulaVal: Decimal;
        UnitCode: Text;
    begin
        TextFormula := Format(DateFormula);
        StartPos := 1;
        Days := 0;

        // Parse the formula
        while StartPos <= StrLen(TextFormula) do begin
            EndPos := StartPos;
            while EndPos <= StrLen(TextFormula) do begin
                if TextFormula[EndPos] in ['0' .. '9', '+', '-'] then
                    EndPos += 1
                else
                    break;
            end;
            FormulaValue := CopyStr(TextFormula, StartPos, EndPos - StartPos);
            StartPos := EndPos;
            if StartPos <= StrLen(TextFormula) then
                UnitCode := CopyStr(TextFormula, StartPos);
            case UnitCode of
                'D':
                    begin
                        Evaluate(FormulaVal, FormulaValue); // Days
                        Days += FormulaVal;
                    end;
                'W':
                    begin
                        Evaluate(FormulaVal, FormulaValue); // Weeks
                        Days += FormulaVal * 7;
                    end;
                'M':
                    begin
                        Evaluate(FormulaVal, FormulaValue); // Months (approximation)
                        Days += FormulaVal * 30;
                    end;
                'Y':
                    begin
                        Evaluate(FormulaVal, FormulaValue); // Years (approximation)
                        Days += FormulaVal * 365;
                    end;
            end;
            StartPos += 1;
        end;

        exit(Days);
    end;

    Procedure DaysToDateFormula(Days: Decimal): DateFormula
    var
        TextFormula: Text;
        MyDateformula: Dateformula;
    begin
        if Days = 0 then
            Evaluate(MyDateformula, '0D')
        else if Days <> 0 then
            Evaluate(MyDateformula, Format(Days) + 'D');
        exit(MyDateformula);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Format Address", 'OnBeforeCompany', '', false, false)]
    local procedure OnBeforeCompany(var AddrArray: array[8] of Text[100]; var CompanyInfo: Record "Company Information"; var IsHandled: Boolean)
   var
   FormatAddress: Codeunit "Format Address";
       CountryRegion: Record "Country/Region";
    begin
            AddrArray[1] := CompanyInfo.Name;
            AddrArray[2] := CompanyInfo.Address;
            AddrArray[3] := CompanyInfo."Address 2"+ ' - ' + CompanyInfo."Post Code";
        IF CountryRegion.Get(CompanyInfo."Country/Region Code") then
            AddrArray[4] := CompanyInfo.City + ', ' + CountryRegion.Name
        else
            AddrArray[4] := CompanyInfo.City;
          
            if CompanyInfo."Phone No. 2" <> '' then
                AddrArray[5] :='Tel: '+ CompanyInfo."Phone No." + ' | Mobile: '+CompanyInfo."Phone No. 2"
            else
            AddrArray[5] := CompanyInfo."Phone No.";
            AddrArray[6] := CompanyInfo."E-Mail";
            AddrArray[7] := CompanyInfo."Home Page";
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling Ext", 'OnBeforesendCommitteeForApproval', '', false, false)]
    Local Procedure CheckCommitteeBeforeApproval(Committee: Record "Committee Header")
    var
        Committeemembers: Record "Committee Members";
        Committeemembersb: Record "Committee Members";
    begin
        Committeemembers.Reset();
        Committeemembers.SetRange("Document No.", Committee."No.");
        if Committeemembers.FindSet() then begin
            repeat
                if Committeemembers."Member No." = '' then
                    Error('Committee Members must have an Employee No');
            until Committeemembers.Next = 0;
        end
        else
            Error('There are no Committee Members in your committee');
        Committeemembersb.Reset();
        Committeemembersb.SetRange("Document No.", Committee."No.");
        Committeemembersb.SetRange(Role, Committeemembersb.Role::Chairperson);
        if not Committeemembersb.FindFirst() then
            Error('There is no Chairperson in your committee');
        Committeemembersb.Reset();
        Committeemembersb.SetRange("Document No.", Committee."No.");
        Committeemembersb.SetRange(Role, Committeemembersb.Role::Secretary);
        if not Committeemembersb.FindFirst() then
            Error('There is no Secretary in your committee');
    end;

    Procedure GetCommitteeSecretary(CommitteeNo: Code[50]): Code[20]
    var
        Committeemembers: Record "Committee Members";
        Emp: Record Employee;
    begin
        Committeemembers.Reset();
        Committeemembers.SetRange("Document No.", CommitteeNo);
        Committeemembers.SetRange(Role, Committeemembers.Role::Secretary);
        if Committeemembers.FindFirst() then begin
            if Emp.Get(Committeemembers."Member No.") then
                exit(Emp."No.");
        end;
        Error('There is no Secretary in your committee');
    end;
    Procedure GetCommitteeChairperson(CommitteeNo: Code[50]): Code[20]
    var
        Committeemembers: Record "Committee Members";
        Emp: Record Employee;
    begin
        Committeemembers.Reset();
        Committeemembers.SetRange("Document No.", CommitteeNo);
        Committeemembers.SetRange(Role, Committeemembers.Role::Chairperson);
        if Committeemembers.FindFirst() then begin
            if Emp.Get(Committeemembers."Member No.") then
                exit(Emp."No.");
        end;
        Error('There is no Chairperson in your committee');
    end;

    procedure GetBudgetCode(BudgetDate:Date)BudgetCode:Code[10]
    var
    BudgetName: Record "G/L Budget Name";
    begin
        BudgetName.Reset();
        BudgetName.SetFilter("Start Date", '<=%1', BudgetDate);
        BudgetName.SetFilter("End Date", '>= %1', BudgetDate);
        if BudgetName.FindFirst() then
            exit(BudgetName.Name)
        else
            Error('There is no budget for the date %1', BudgetDate);
    end;
    

    Procedure ConvertTextToCamelCase(InputText: Text): Text;
    var
    CamelCaseText: Text;
                Words: array[5] of Text;
                ListWordText: List of [Text];
                i: Integer;
                Word: Text;
                begin
                    Clear(ListWordText);
                ListWordText.Add(InputText); // Add the input text to the list
                ListWordText := InputText.Split(' '); // Or other delimiters

                CamelCaseText := '';
                foreach Word in ListWordText do begin
                    if Word <> '' then begin
                        if CopyStr(Word, 1, 1) <> '(' then
                            CamelCaseText += UpperCase(CopyStr(Word, 1, 1)) + LowerCase(CopyStr(Word, 2)) + ' ';
                    end;
                end;
                exit(CamelCaseText);
                end;
    [EventSubscriber(ObjectType::Table, Database::Employee, OnBeforeOnInsert, '', false,false)]
    local procedure OnBeforeOnInsert(var Employee: Record Employee; var xEmployee: Record Employee; var IsHandled: Boolean)
    var
    TypeOfEmployee: Record "Type of Employee";
     NoSeriesMgts: Codeunit "No. Series";
      HumanResSetup: Record "Human Resources Setup";
    begin
        if Employee."No." = '' then begin
            Employee.Status := Employee.Status::Active;
            Case Employee."Type of Employee" of
                Employee."Type of Employee"::Casual,
                Employee."Type of Employee"::Intern,
                Employee."Type of Employee"::Seconded,
                Employee."Type of Employee"::"Short Term":
                    begin
                        TypeOfEmployee.Reset();
                        TypeOfEmployee.SetRange("Type of Employee", Employee."Type of Employee");
                        if TypeOfEmployee.FindFirst() then begin
                            TypeOfEmployee.TestField("No series");
                            Employee."No." := NoSeriesMgts.GetNextNo(TypeOfEmployee."No series", Today, true);
                        end else
                            Error('Type of Employee %1 is not setup');
                    end;
                Employee."Type of Employee"::Permanent,
                Employee."Type of Employee"::Contract:
                    begin
                        Employee."Probation Status" := Employee."Probation Status"::"On Probation";
                        HumanResSetup.Get();
                        HumanResSetup.TestField("Employee Nos.");
                        Employee."No." := NoSeriesMgts.GetNextNo(HumanResSetup."Employee Nos.", Today, true);
                    end;
            End;
        end;

    end;
// [EventSubscriber(ObjectType::Codeunit, 1535, 'OnAfterCreateApprReqForApprTypeWorkflowUserGroup', '', false, false)]
//     local procedure OnAfterCreateApprReqForApprTypeWorkflowUserGroup(WorkflowStepArgument: Record "Workflow Step Argument"; ApprovalEntryArgument: Record "Approval Entry")
//     var
// 	GeneLedSetup: Record "General Ledger Setup";
// 	begin
// 	GeneLedSetup.Get();
// if GeneLedSetup."Auto Delegate" then begin
//                                 if CheckEmployeeLeaveStatus(WkFlowUserGrp."User Name") then begin
//                                     usersetup.Reset();
//                                     usersetup.SetRange("User ID", WkFlowUserGrp."User Name");
//                                     if usersetup.FindFirst() then begin
//                                         usersetup.TestField(Substitute);
//                                         ApproverId := usersetup.Substitute;
//                                     end
//                                 end else
//                                     ApproverId := WkFlowUserGrp."User Name";
//                             end else
//                                 ApproverId := WkFlowUserGrp."User Name";
								
// 								end;
								
								
// 								local procedure CheckEmployeeLeaveStatus(EmployeeUserID: Code[50]): Boolean
//     var
//         myInt: Integer;
//         leaveapplicationuser: Record "Leave Application";
//         leaveexists: Boolean;
//     begin
//         clear(leaveexists);
//         leaveapplicationuser.Reset();
//         leaveapplicationuser.SetRange("User ID", EmployeeUserID);
//         leaveapplicationuser.SetFilter("Start Date", '<=%1', Today);
//         leaveapplicationuser.SetFilter("End Date", '>=%1', Today);
//         leaveapplicationuser.SetFilter(ServiceInstanceId(), '%1', leaveapplicationuser.Status::Approved);
//         if leaveapplicationuser.FindFirst() then
//             leaveexists := true
//         else
//             leaveexists := false;

//         exit(leaveexists);
//     end;
}
   
