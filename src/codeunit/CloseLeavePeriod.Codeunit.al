codeunit 52203434 "Close Leave Period"
{

    trigger OnRun()
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnCloseLeavePeriod(LeaveCalendar: Record "Leave Calendar")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnBeforeCloseLeavePeriod(LeaveCalendar: Record "Leave Calendar")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnAfterCloseLeavePeriod(LeaveCalendar: Record "Leave Calendar")
    begin
    end;

    [BusinessEvent(false)]
    local procedure IanOnBeforeOpenNewLeavePeriod(LeaveCalendar: Record "Leave Calendar")
    begin
    end;

    local procedure IanCheckIfLeaveTypeHasMaxLeaveDays(LeaveType: Code[20]) YesNo: Boolean
    var
        LeaveTypes: Record "Leave Types";
    begin
        if LeaveTypes.Get(LeaveType) then begin
            if LeaveTypes."Carry Forward Allowed" then
                exit(true)
            else
                exit(false);
        end;
    end;

    local procedure IanGetMaxNooLeaveDaysCarryFoward(LeaveType: Code[20]): Decimal
    var
        LeaveTypes: Record "Leave Types";
    begin
        if LeaveTypes.Get(LeaveType) then begin
            exit(LeaveTypes."Max Carry Forward Days");
        end;
    end;

    local procedure IanGetBalanceForEmployeeForLeaveType(LeaveType: Code[20]; EmployeeCode: Code[30]; LeaveYear: Code[30]): Decimal
    var
        LeaveEntries: Record "Leave Ledger Entries";
    begin
        LeaveEntries.Reset();
        LeaveEntries.SetRange("Leave Type", LeaveType);
        LeaveEntries.SetRange("Leave Year Code", LeaveYear);
        LeaveEntries.SetRange("Employee No.", EmployeeCode);
        if LeaveEntries.FindSet then begin
            LeaveEntries.CalcSums(Quantity);
            exit(LeaveEntries.Quantity);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Close Leave Period", 'IanOnBeforeCloseLeavePeriod', '', false, false)]
    local procedure IanCheckIfThereIsNoLeaveTypeWithMarkedForCarryFoward(LeaveCalendar: Record "Leave Calendar")
    var
        LeaveTypes: Record "Leave Types";
    begin

        LeaveTypes.Reset();
        LeaveTypes.SetRange("Carry Forward Allowed", true);
        if not LeaveTypes.FindFirst() then begin
            if not Confirm('No leave type has been marked for carry foward of leave balances to the next period \ Do you wish to continue?') then
                exit;
            IanCreateNewPeriod(LeaveCalendar);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Close Leave Period", 'IanOnCloseLeavePeriod', '', false, false)]
    local procedure IanCloseLeavePeriod(LeaveCalendar: Record "Leave Calendar")
    var
        EmployeesHR: Record Employee;
        LeaveTypes: Record "Leave Types";
        LineNo: Integer;
        IanSoftFactory: Codeunit IanSoftFactory;
        NoOfFDaysCarryFoward: Decimal;
        LeaveBalance: Decimal;
        MaxLeaveDaysToCarry: Decimal;
        LeaveJournalTemplate: Code[40];
        LeaveJournalBatch: Code[40];
        LeaveJournalLine: Record "Leave Journal Line";
        LeaveSetup: Record "Leave Setup";
        ProgressWindow: Dialog;
        RenewableDays: Decimal;
        LeaveDaysToAccrueMatrix: Record "Leave Days To Accrue Matrix";
    begin

        IanOnBeforeCloseLeavePeriod(LeaveCalendar);

        LeaveSetup.Get;
        LeaveJournalTemplate := LeaveSetup."Leave Journal Template";
        LeaveJournalBatch := LeaveSetup."Leave Journal Batch";

        IanSoftFactory.IanCreateLeaveJournalBatch(LeaveJournalTemplate, LeaveJournalBatch);
        IanSoftFactory.IanDeleteLeaveJournalLines(LeaveJournalTemplate, LeaveJournalBatch);


        LeaveTypes.Reset();
        LeaveTypes.SetRange(Disabled, false);
        if LeaveTypes.FindSet then begin
            ProgressWindow.Open('Processing Leave Balance #1#################################################################');
            repeat
                ProgressWindow.Update(1, LeaveTypes.Code + ':' + LeaveTypes.Description);
                if IanCheckIfLeaveTypeHasMaxLeaveDays(LeaveTypes.Code) or (LeaveTypes.Days > 0) then begin
                    MaxLeaveDaysToCarry := IanGetMaxNooLeaveDaysCarryFoward(LeaveTypes.Code);
                    EmployeesHR.Reset();
                    EmployeesHR.SetFilter("employee status", '=%1|=%2', EmployeesHR."employee status"::Active, EmployeesHR."employee status"::OnLeave);
                    EmployeesHR.SetFilter("Type of Employee", '%1|%2|%3', EmployeesHR."Type of Employee"::Contract, EmployeesHR."Type of Employee"::Seconded,
                                                                        EmployeesHR."Type of Employee"::Arch);
                    if EmployeesHR.FindSet then begin
                        repeat
                            LeaveBalance := IanGetBalanceForEmployeeForLeaveType(LeaveTypes.Code, EmployeesHR."No.", LeaveCalendar."Calendar Code");
                            NoOfFDaysCarryFoward := LeaveBalance;
                            if (NoOfFDaysCarryFoward > MaxLeaveDaysToCarry) and (MaxLeaveDaysToCarry > 0) then
                                NoOfFDaysCarryFoward := MaxLeaveDaysToCarry;
                            if LeaveTypes."Carry Forward Allowed" then begin
                                RenewableDays := 0;
                                if LeaveTypes.Gender in [LeaveTypes.Gender::" "] then begin
                                    if LeaveDaysToAccrueMatrix.Get(LeaveTypes.Code, EmployeesHR.Grade) then
                                        RenewableDays := LeaveDaysToAccrueMatrix."Days To Assign";
                                end;
                                if (LeaveTypes.Gender in [LeaveTypes.Gender::Female]) and (EmployeesHR.Gender in [EmployeesHR.Gender::Female]) then
                                    if LeaveDaysToAccrueMatrix.Get(LeaveTypes.Code, EmployeesHR.Grade) then
                                        RenewableDays := LeaveDaysToAccrueMatrix."Days To Assign";
                                if (LeaveTypes.Gender in [LeaveTypes.Gender::Male]) and (EmployeesHR.Gender in [EmployeesHR.Gender::Male]) then
                                    if LeaveDaysToAccrueMatrix.Get(LeaveTypes.Code, EmployeesHR.Grade) then
                                        RenewableDays := LeaveDaysToAccrueMatrix."Days To Assign";
                                LineNo := LineNo + 1;
                                if NoOfFDaysCarryFoward > 0 then
                                    IanSoftFactory.IanBuildLeaveJournal(LeaveJournalTemplate, LeaveJournalBatch, LineNo, Format(Date2DMY(CalcDate('1D', LeaveCalendar."End Date"), 3)), EmployeesHR."No.",
                                                                        Today, LeaveJournalLine."Leave Entry Type"::OpeinigBalance, 'OPENBAL', NoOfFDaysCarryFoward,
                                                                        'Balance from ' + Format(LeaveCalendar."Calendar Code") + ' brought foward',
                                                                        EmployeesHR."Global Dimension 1 Code", EmployeesHR."Global Dimension 2 Code",
                                                                        LeaveTypes.Code, 0D, 0D, 'OPENBAL');
                                if EmployeesHR."Long Term" then begin
                                    LineNo := LineNo + 1;
                                    if RenewableDays > 0 then
                                        IanSoftFactory.IanBuildLeaveJournal(LeaveJournalTemplate, LeaveJournalBatch, LineNo, Format(Date2DMY(CalcDate('1D', LeaveCalendar."End Date"), 3)), EmployeesHR."No.",
                                                                            Today, LeaveJournalLine."Leave Entry Type"::Advance, 'OPENBAL', RenewableDays,
                                                                            'Opening Balance for the period ' + Format(Date2DMY(CalcDate('1D', LeaveCalendar."End Date"), 3)),
                                                                            EmployeesHR."Global Dimension 1 Code", EmployeesHR."Global Dimension 2 Code",
                                                                            LeaveTypes.Code, 0D, 0D, 'OPENBAL');
                                end;
                            end else begin
                                RenewableDays := 0;
                                if LeaveTypes.Gender in [LeaveTypes.Gender::" "] then
                                    if LeaveDaysToAccrueMatrix.Get(LeaveTypes.Code, EmployeesHR.Grade) then
                                        RenewableDays := LeaveDaysToAccrueMatrix."Days To Assign";
                                if (LeaveTypes.Gender in [LeaveTypes.Gender::Female]) and (EmployeesHR.Gender in [EmployeesHR.Gender::Female]) then
                                    if LeaveDaysToAccrueMatrix.Get(LeaveTypes.Code, EmployeesHR.Grade) then
                                        RenewableDays := LeaveDaysToAccrueMatrix."Days To Assign";
                                if (LeaveTypes.Gender in [LeaveTypes.Gender::Male]) and (EmployeesHR.Gender in [EmployeesHR.Gender::Male]) then
                                    if LeaveDaysToAccrueMatrix.Get(LeaveTypes.Code, EmployeesHR.Grade) then
                                        RenewableDays := LeaveDaysToAccrueMatrix."Days To Assign";
                                LineNo := LineNo + 1;
                                if RenewableDays > 0 then
                                    IanSoftFactory.IanBuildLeaveJournal(LeaveJournalTemplate, LeaveJournalBatch, LineNo, Format(Date2DMY(CalcDate('1D', LeaveCalendar."End Date"), 3)), EmployeesHR."No.",
                                                                        Today, LeaveJournalLine."Leave Entry Type"::OpeinigBalance, 'OPENBAL', RenewableDays,
                                                                        'Opening Balance for the period ' + Format(Date2DMY(CalcDate('1D', LeaveCalendar."End Date"), 3)),
                                                                        EmployeesHR."Global Dimension 1 Code", EmployeesHR."Global Dimension 2 Code",
                                                                        LeaveTypes.Code, 0D, 0D, 'OPENBAL');
                            end;
                        until EmployeesHR.Next = 0;
                    end;
                end;
            until LeaveTypes.Next = 0;
            ProgressWindow.Close();
        end;

        IanSoftFactory.IanPostLeaveJournalLines(LeaveJournalTemplate, LeaveJournalBatch);
        IanOnAfterCloseLeavePeriod(LeaveCalendar);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Close Leave Period", 'IanOnAfterCloseLeavePeriod', '', false, false)]
    local procedure IanCreateNewPeriod(LeaveCalendar: Record "Leave Calendar")
    var
        LeaveCalendarVar: Record "Leave Calendar";
    begin
        IanOnBeforeOpenNewLeavePeriod(LeaveCalendar);
        if LeaveCalendarVar.Get(LeaveCalendar."Calendar Code") then begin

            if LeaveCalendar.Get(Format(Date2DMY(CalcDate('1D', LeaveCalendar."End Date"), 3))) then
                LeaveCalendar.Delete;

            //Create new period
            LeaveCalendarVar.Init;
            LeaveCalendarVar."Calendar Code" := Format(Date2DMY(CalcDate('1D', LeaveCalendar."End Date"), 3));
            LeaveCalendarVar."Created By" := UserId;
            LeaveCalendarVar."Start Date" := CalcDate('1D', LeaveCalendar."End Date");
            LeaveCalendarVar."End Date" := CalcDate('1Y', LeaveCalendar."End Date");
            LeaveCalendarVar.Validate("End Date");
            LeaveCalendarVar."Current Leave Calendar" := true;
            LeaveCalendarVar.Description := LeaveCalendarVar."Calendar Code" + ' Leave Calender';
            LeaveCalendarVar."Date Created" := Today;
            LeaveCalendarVar."Last Modified By" := UserId;
            LeaveCalendarVar."Date Modified" := Today;
            if LeaveCalendarVar.Insert then
                Message('Leave period %1 has been closed and %2 opened', LeaveCalendar."Calendar Code",
                          Format(Date2DMY(CalcDate('1D', LeaveCalendar."End Date"), 3)));
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Close Leave Period", 'IanOnBeforeOpenNewLeavePeriod', '', false, false)]
    local procedure IanExecuteClosure(LeaveCalendar: Record "Leave Calendar")
    var
        LeaveCalendarVar: Record "Leave Calendar";
    begin
        if LeaveCalendarVar.Get(LeaveCalendar."Calendar Code") then begin
            LeaveCalendarVar."Current Leave Calendar" := false;
            LeaveCalendarVar.Closed := true;
            LeaveCalendarVar."Closed On" := Today;
            LeaveCalendarVar."Closed By" := UserId;
            LeaveCalendarVar.Modify(true);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Close Leave Period", 'IanOnAfterCloseLeavePeriod', '', false, false)]
    local procedure IanCLoseLeaveLedgerEntriesForClosedPeriod(LeaveCalendar: Record "Leave Calendar")
    var
        LeaveEntries: Record "Leave Ledger Entries";
    begin
        LeaveEntries.Reset();
        LeaveEntries.SetRange("Leave Year Code", LeaveCalendar."Calendar Code");
        if LeaveEntries.FindSet then begin
            repeat
                LeaveEntries.Closed := true;
                LeaveEntries.Modify(true);
            until LeaveEntries.Next = 0;
        end;
    end;
}

