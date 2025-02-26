codeunit 52203423 "Accrue Leave Days"
{

    trigger OnRun()
    begin

        if IanCheckIfTodayIsInAccountingPeriod(Today) then begin
            LeaveSetup.Get();
            JournalTemplate := LeaveSetup."Leave Journal Template";
            JournalBatch := LeaveSetup."Leave Journal Batch";
            LeaveCalendar.Reset();
            LeaveCalendar.SetRange("Current Leave Calendar", true);
            if LeaveCalendar.FindFirst() then begin
                IanSoftFactory.IanCreateLeaveJournalBatch(JournalTemplate, JournalBatch);
                IanSoftFactory.IanDeleteLeaveJournalLines(JournalTemplate, JournalBatch);
                LineNo := 1;
                LeaveTypes.Reset();
                LeaveTypes.SetRange("Acrue Days", true);
                if LeaveTypes.FindSet then begin
                    repeat
                        Employee.Reset();
                        Employee.SetRange(Status, Employee.Status::Active);
                        Employee.SetFilter("Type of Employee", '%1|%2', Employee."Type of Employee"::Arch, Employee."Type of Employee"::Contract);
                        Employee.SetFilter("Employment Date", '<>%1', 0D);
                        if Employee.FindSet then begin
                            repeat
                                DaysToPost := 0;
                                DaysToPost := IanGetNoOfDaysToPost(Employee.Grade, LeaveTypes.Code);
                                DaysToPost := IanProrateDays(Employee."Employment Date", DaysToPost, Today);
                                LineNo := LineNo + 1;
                                if Employee."Long Term" then
                                    IanSoftFactory.IanBuildLeaveJournal(JournalTemplate, JournalBatch, LineNo, LeaveCalendar."Calendar Code", Employee."No.",
                                                                            Today, LeaveJournalLine."Leave Entry Type"::Accrued, 'ACCRUED', DaysToPost,
                                                                            'Days Accrued for ' + Format(Today, 0, '<Month Text>/<Year4>'), Employee."Global Dimension 1 Code",
                                                                            Employee."Global Dimension 2 Code", LeaveTypes.Code, 0D, 0D, 'ACCRUED');
                                if not Employee."Long Term" then
                                    IanSoftFactory.IanBuildLeaveJournal(JournalTemplate, JournalBatch, LineNo, LeaveCalendar."Calendar Code", Employee."No.",
                                                                            Today, LeaveJournalLine."Leave Entry Type"::Accrued, 'ACCRUED', DaysToPost,
                                                                            'Days accrued for ' + Format(Today, 0, '<Month Text>/<Year4>'), Employee."Global Dimension 1 Code",
                                                                            Employee."Global Dimension 2 Code", LeaveTypes.Code, 0D, 0D, 'ACCRUED');
                                NotifyOnAccruedLeaveDays(Employee."No.", LeaveCalendar."Calendar Code");
                            until Employee.Next = 0;
                        end;
                    until LeaveTypes.Next = 0;
                    IanSoftFactory.IanPostLeaveJournalLinesAccrual(JournalTemplate, JournalBatch);

                end;
            end;
        end;
    end;

    var
        IanSoftFactory: Codeunit IanSoftFactory;
        LeaveTypes: Record "Leave Types";
        Employee: Record Employee;
        JournalTemplate: Code[30];
        JournalBatch: Code[50];
        LeaveSetup: Record "Leave Setup";
        LineNo: Integer;
        LeaveCalendar: Record "Leave Calendar";
        LeaveJournalLine: Record "Leave Journal Line";
        DaysToPost: Decimal;

    local procedure IanGetDateOfJoin(EmployeeCode: Code[50]): Date
    var
        Employee: Record Employee;
    begin
        if Employee.Get(EmployeeCode) then
            exit(Employee."Employment Date");
    end;

    local procedure IanGetLastAccrualDate(EmployeeCode: Code[50]; LeaveType: Code[50]; LeaveCalendar: Code[50]): Date
    var
        LeaveEntries: Record "Leave Ledger Entries";
    begin

        LeaveEntries.Reset();
        LeaveEntries.SetCurrentKey("Posting Date");
        LeaveEntries.SetRange("Employee No.", EmployeeCode);
        LeaveEntries.SetRange("Leave Type", LeaveType);
        LeaveEntries.SetRange("Leave Entry Type", LeaveEntries."Leave Entry Type"::Accrued);
        if LeaveEntries.FindLast then
            exit(LeaveEntries."Posting Date");
    end;

    local procedure IanGetNoOfDaysToPost(Grade: Code[20]; LeaveType: Code[50]): Decimal
    var
        LeaveDaysToAccrueMatrix: Record "Leave Days To Accrue Matrix";
    begin

        LeaveDaysToAccrueMatrix.Reset();
        LeaveDaysToAccrueMatrix.SetRange("Employee Grade Code", Grade);
        LeaveDaysToAccrueMatrix.SetRange("Leave Type", LeaveType);
        if LeaveDaysToAccrueMatrix.FindFirst() then
            exit(LeaveDaysToAccrueMatrix."Days To Assign");
    end;

    local procedure IanGetCurrentLeaveCalenderCode(): Code[20]
    var
        LeaveCalendar: Record "Leave Calendar";
    begin
        LeaveCalendar.Reset();
        LeaveCalendar.SetRange("Current Leave Calendar", true);
        if LeaveCalendar.FindFirst() then
            exit(LeaveCalendar."Calendar Code");
    end;

    local procedure IanGetLastDateOfLeaveCalender(LeaveCalendarCode: Code[50]): Date
    var
        LeaveCalendar: Record "Leave Calendar";
    begin
        if LeaveCalendar.Get(LeaveCalendarCode) then
            exit(LeaveCalendar."End Date");
    end;

    procedure IanCheckIfTodayIsInAccountingPeriod(DateToCHeck: Date) DateFound: Boolean
    var
        AccountingPeriod: Record "Accrual Period";
        LastDate: Date;
        CalendarCode: Code[50];
    begin
        CalendarCode := IanGetCurrentLeaveCalenderCode();
        AccountingPeriod.Reset();
        AccountingPeriod.SetRange("Calender Code", CalendarCode);
        AccountingPeriod.SetRange("Starting Date", DateToCHeck);
        exit(AccountingPeriod.FindFirst);
    end;

    local procedure IanProrateDays(DateofJoin: Date; DaysToAccrue: Decimal; AccrualPeriod: Date): Decimal
    begin
        if (Date2DMY(DateofJoin, 2) = Date2DMY(AccrualPeriod, 2)) and (Date2DMY(DateofJoin, 3) = Date2DMY(AccrualPeriod, 3)) then begin
            DaysToAccrue := Round((DaysToAccrue / 30) * (30 - Date2DMY(DateofJoin, 1)));
            exit(DaysToAccrue);
        end else
            exit(DaysToAccrue);
    end;

    Local Procedure GetAnnualLeaveBalance(EmployeeNo: Code[20]; LeaveCalendar: Code[50]): Decimal
    var
        LeaveEntries: Record "Leave Ledger Entries";
        Balance: Decimal;
        LeaveTypes: Record "Leave Types";
    begin
        Balance := 0;
        LeaveTypes.Reset();
        LeaveTypes.SetRange("Acrue Days", true);
        LeaveTypes.SetRange("Is Annual Leave", true);
        if LeaveTypes.FindFirst() then begin
            LeaveEntries.Reset();
            LeaveEntries.SetCurrentKey("Posting Date");
            LeaveEntries.SetRange("Employee No.", EmployeeNo);
            LeaveEntries.SetRange("Leave Type", LeaveTypes.Code);
            LeaveEntries.SetRange("Leave Year Code", LeaveCalendar);
            LeaveEntries.SetFilter("Leave Entry Type", '<>%1', LeaveEntries."Leave Entry Type"::Earned);
            LeaveEntries.SetRange(Closed, false);
            if LeaveEntries.findSet() then begin

                repeat
                    Balance := Balance + LeaveEntries.Quantity;
                until LeaveEntries.Next = 0;
            end;
        end;
        exit(Balance);
    end;

    Local Procedure NotifyOnAccruedLeaveDays(EmployeeNo: Code[20]; LeaveCalendar: Code[50])
    var
        HRNotificationSetup: Record "Hr Notification Setup";
        LeaveBalance: Decimal;
        Emp: Record Employee;
        CCRecipients: List of [Text];
        BCCRecipients: List of [Text];
        ToRecipients: List of [Text];
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        UserSetup: Record "User Setup";
        IansoftFactory: Codeunit IanSoftFactory;
    begin
        LeaveBalance := 0;
        Body := '';
        Subject := '';
        Clear(ToRecipients);
        Clear(CCRecipients);
        Clear(BCCRecipients);
        LeaveBalance := GetAnnualLeaveBalance(EmployeeNo, LeaveCalendar);
        HRNotificationSetup.Get();
        if HRNotificationSetup."Leave Days To Notify" = 0 then
            exit;
        if LeaveBalance >= HRNotificationSetup."Leave Days To Notify" then begin
            Emp.Get(EmployeeNo);
            Subject := StrSubstNo('%1 Leave Days Accrued', Emp."Full Name");
            Body := 'Dear ' + Emp."Full Name" + ', ' + 'This is to inform you that you have accrued a total of ' + Format(LeaveBalance) + ' days on your annual leave';
            Body += '<br>Please plan your leave days accordingly.';
            // Body += '<br> Thank you. <br>';
            Body += IansoftFactory.GetHRMailFooter(true);
            ToRecipients.Add(Emp."E-Mail");
            UserSetup.Reset();
            UserSetup.SetRange("Contract Management", true);
            if UserSetup.FindSet() then begin
                repeat
                    if UserSetup."E-Mail" <> '' then
                        CCRecipients.add(UserSetup."E-Mail");
                until UserSetup.Next() = 0;
            end;
            EmailMessage.Create(ToRecipients, Subject, Body, true, CCRecipients, BCCRecipients);
            Email.Send(EmailMessage)
        end;
    end;
}

