codeunit 52203435 "Close Medical Calender"
{

    trigger OnRun()
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnCloseMedicalYear(MedicalCalendar: Record "Medical Calendar")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnBeforeCloseMedicalYear(MedicalCalendar: Record "Medical Calendar")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnAfterCloseMedicalYear(MedicalCalendar: Record "Medical Calendar")
    begin
    end;

    [BusinessEvent(false)]
    local procedure IanOnBeforeOpenNewMedicalYear(MedicalCalendar: Record "Medical Calendar")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Close Medical Calender", 'IanOnCloseMedicalYear', '', false, false)]
    local procedure IanCloseMedicalYear(MedicalCalendar: Record "Medical Calendar")
    var
        EmployeesHR: Record Employee;
        MedicalTypes: Record "Medical Cover Types";
        LineNo: Integer;
        IanSoftFactory: Codeunit IanSoftFactory;
        NoOfFDaysCarryFoward: Decimal;
        LeaveBalance: Decimal;
        MaxLeaveDaysToCarry: Decimal;
        LeaveJournalTemplate: Code[40];
        LeaveJournalBatch: Code[40];
        MedicalJournalLine: Record "Medical Journal Line";
        LeaveSetup: Record "Medical Cover Setup";
        ProgressWindow: Dialog;
        RenewableDays: Decimal;
    begin

        IanOnBeforeCloseMedicalYear(MedicalCalendar);

        LeaveSetup.Get;
        LeaveJournalTemplate := LeaveSetup."Leave Journal Template";
        LeaveJournalBatch := LeaveSetup."Leave Journal Batch";

        IanSoftFactory.IanCreateMedicalJournalBatch(LeaveJournalTemplate, LeaveJournalBatch);
        IanSoftFactory.IanDeleteMedicalJournalLines(LeaveJournalTemplate, LeaveJournalBatch);



        MedicalTypes.Reset();
        MedicalTypes.SetRange(Disabled, false);
        if MedicalTypes.FindSet then begin
            ProgressWindow.Open('Processing Leave Balance #1#################################################################');
            repeat
                ProgressWindow.Update(1, MedicalTypes.Code + ':' + MedicalTypes.Description);
                EmployeesHR.Reset();
                EmployeesHR.SetFilter("Employee Status", '=%1|=%2', EmployeesHR."Employee Status"::Active, EmployeesHR."Employee Status"::OnLeave);
                if EmployeesHR.FindSet then begin
                    repeat
                        IanSoftFactory.IanBuildMedicalJournal(LeaveJournalTemplate, LeaveJournalBatch, LineNo, Format(Date2DMY(CalcDate('1D', MedicalCalendar."End Date"), 3)), EmployeesHR."No.",
                                                            Today, MedicalJournalLine."Medical Entry Type"::OpeinigBalance, 'OPENBAL', MedicalTypes."Annual Amount",
                                                            'Opening Balance',
                                                            EmployeesHR."Global Dimension 1 Code", EmployeesHR."Global Dimension 2 Code",
                                                            MedicalTypes.Code, 0D, 0D, 'OPENBAL');
                    until EmployeesHR.Next = 0;
                end;
            until MedicalTypes.Next = 0;
            ProgressWindow.Close();
        end;

        IanSoftFactory.IanPostMedicalJournalLines(LeaveJournalTemplate, LeaveJournalBatch);
        IanOnAfterCloseMedicalYear(MedicalCalendar);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Close Medical Calender", 'IanOnAfterCloseMedicalYear', '', false, false)]
    local procedure IanCreateMedicalYear(MedicalCalendar: Record "Medical Calendar")
    var
        MedicalCalendarVar: Record "Medical Calendar";
    begin
        IanOnBeforeOpenNewMedicalYear(MedicalCalendar);
        if MedicalCalendarVar.Get(MedicalCalendar."Calendar Code") then begin

            if MedicalCalendar.Get(Format(Date2DMY(CalcDate('1D', MedicalCalendar."End Date"), 3))) then
                MedicalCalendar.Delete;

            //Create new period
            MedicalCalendarVar.Init;
            MedicalCalendarVar."Calendar Code" := Format(Date2DMY(CalcDate('1D', MedicalCalendar."End Date"), 3));
            MedicalCalendarVar."Created By" := UserId;
            MedicalCalendarVar."Start Date" := CalcDate('1D', MedicalCalendar."End Date");
            MedicalCalendarVar."End Date" := CalcDate('1Y', MedicalCalendar."End Date");
            MedicalCalendarVar.Validate("End Date");
            MedicalCalendarVar."Current Leave Calendar" := true;
            MedicalCalendarVar.Description := MedicalCalendarVar."Calendar Code" + ' Leave Calender';
            MedicalCalendarVar."Date Created" := Today;
            MedicalCalendarVar."Last Modified By" := UserId;
            MedicalCalendarVar."Date Modified" := Today;
            if MedicalCalendarVar.Insert then
                Message('Leave period %1 has been closed and %2 opened', MedicalCalendar."Calendar Code",
                          Format(Date2DMY(CalcDate('1D', MedicalCalendar."End Date"), 3)));
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Close Medical Calender", 'IanOnBeforeCloseMedicalYear', '', false, false)]
    local procedure IanExecuteClosure(MedicalCalendar: Record "Medical Calendar")
    var
        MedicalCalendarVar: Record "Medical Calendar";
    begin
        if MedicalCalendarVar.Get(MedicalCalendar."Calendar Code") then begin
            MedicalCalendarVar."Current Leave Calendar" := false;
            MedicalCalendarVar.Closed := true;
            MedicalCalendarVar."Closed On" := Today;
            MedicalCalendarVar."Closed By" := UserId;
            MedicalCalendarVar.Modify(true);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Close Medical Calender", 'IanOnAfterCloseMedicalYear', '', false, false)]
    local procedure IanCLoseMedicalLedgerEntriesForClosedPeriod(MedicalCalendar: Record "Medical Calendar")
    var
        MedicalEntries: Record "Medical Ledger Entries";
    begin
        MedicalEntries.Reset();
        MedicalEntries.SetRange("Medical Year Code", MedicalCalendar."Calendar Code");
        if MedicalEntries.FindSet then begin
            repeat
                MedicalEntries.Closed := true;
                MedicalEntries.Modify(true);
            until MedicalEntries.Next = 0;
        end;
    end;
}

