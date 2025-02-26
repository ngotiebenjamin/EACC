codeunit 52203475 "Modify Leave Applications"
{

    trigger OnRun()
    begin
    end;

    procedure IanCheckIfDayIsAWeekend(Day: Date): Boolean
    var
        Date: Record Date;
    begin
        Date.Reset();
        Date.SetRange("Period Start", Day);
        Date.SetRange("Period Type", Date."Period Type"::Date);
        if Date.FindFirst() then
            if Date."Period Name" in ['Saturday', 'Sunday'] then
                exit(true)
            else
                exit(false);
    end;

    procedure IanCheckApprovedLeaveApplication(Day: Date; CalenderCode: Code[20]): Boolean
    var
        leaveApplication: Record "leave Application";
        IanSoftFactory: Codeunit IanSoftFactory;
        LeaveJournalTemplate: Code[40];
        LeaveJournalBatch: Code[40];
        LeaveJournalLine: Record "Leave Journal Line";
        LeaveSetup: Record "Leave Setup";
        LineNo: Integer;
        DayofInterest: Date;
        DayWithinLeaveApp: Boolean;
    begin
        leaveApplication.Reset();
        leaveApplication.SetRange("Leave Calender Code", CalenderCode);
        leaveApplication.SetRange(Posted, true);
        leaveApplication.SetRange(Status, leaveApplication.Status::Approved);
        if leaveApplication.FindSet then begin
            LeaveSetup.Get;
            LeaveJournalTemplate := LeaveSetup."Leave Journal Template";
            LeaveJournalBatch := LeaveSetup."Leave Journal Batch";

            IanSoftFactory.IanCreateLeaveJournalBatch(LeaveJournalTemplate, LeaveJournalBatch);
            IanSoftFactory.IanDeleteLeaveJournalLines(LeaveJournalTemplate, LeaveJournalBatch);

            repeat
                DayWithinLeaveApp := false;
                DayofInterest := Day;
                if (DayofInterest >= leaveApplication."Start Date") and (DayofInterest <= leaveApplication."End Date") then
                    DayWithinLeaveApp := true;
                if DayWithinLeaveApp then begin
                    LineNo := LineNo + 1;
                    IanSoftFactory.IanBuildLeaveJournal(LeaveJournalTemplate, LeaveJournalBatch, LineNo, leaveApplication."Leave Calender Code", leaveApplication."Employee No",
                                                        Today, LeaveJournalLine."Leave Entry Type"::Reimbursement, leaveApplication."Application No", 1,
                                                        'Leave Days reimbursed for holiday of ' + Format(Day),
                                                        leaveApplication."Global Dimension 1 Code", leaveApplication."Global Dimension 2 Code",
                                                        leaveApplication."Leave Code", 0D, 0D, leaveApplication."Application No");

                    /*leaveApplication.VALIDATE("Days Applied");
                    leaveApplication.MODIFY(TRUE);*/
                end;
            until leaveApplication.Next = 0;
            IanSoftFactory.IanPostLeaveJournalLines(LeaveJournalTemplate, LeaveJournalBatch);
        end;

    end;
}

