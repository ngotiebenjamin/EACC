codeunit 52203474 "Leave Balance Reminder"
{

    trigger OnRun()
    Var
        CCRecipients: List of [Text];
        BCCRecipients: List of [Text];
        ToRecipients: List of [Text];
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        LineManager: Record Employee;
    begin
        // IF NOT AccrueLeaveDays.IanCheckIfTodayIsInAccountingPeriod(TODAY) THEN
        //  EXIT;
        Employee.Reset();
        Employee.SetFilter("employee status", '=%1|=%2', Employee."employee status"::Active, Employee."employee status"::OnLeave);
        if Employee.FindSet then begin
            repeat

                LeaveTypes.Reset();
                LeaveTypes.SetFilter("Leave Balance Notification", '>%1', 0);
                LeaveTypes.SetRange("Is Annual Leave", true);
                if LeaveTypes.FindSet then begin
                    repeat
                        LeaveCalender.Reset();
                        LeaveCalender.SetRange("Current Leave Calendar", true);
                        if LeaveCalender.FindFirst() then begin
                            Employee.CalcFields("Annual Leave Balance");
                            if Employee."Annual Leave Balance" > LeaveTypes."Leave Balance Notification" then begin
                                Clear(ToRecipients);
                                Clear(CCRecipients);
                                Clear(BCCRecipients);
                                ToRecipients.Add(Employee."Company E-Mail");
                                if LineManager.Get(Employee."Manager No.") then
                                    CCRecipients.Add(LineManager."E-Mail");
                                Subject := 'Leave Balance Reminder';
                                Body := 'Dear ' + Employee."First Name" + ' <br><br>We refer to your leave balance to date, which is ' +
                                      Format(Employee."Annual Leave Balance") + ' days  <br><br>' +
                                      'By a copy of this email, you are hereby reminded and advised to liaise with your supervisor to<br>' +
                                      'discuss modalities of utilizing these days to enhance work life balance<br><br>' +
                                      'Regards,<br>HR';
                                EmailMessage.Create(ToRecipients, Subject, Body, true, CCRecipients, BCCRecipients);
                                Email.Send(EmailMessage);
                            end;
                        end;
                    until LeaveTypes.Next = 0;
                end;
            until Employee.Next = 0;
        end;
    end;

    var
        SenderName: Text;
        SenderAddress: Text;
        Recipients: list of [Text];
        Subject: Text;
        Body: Text;
        ReceiverName: Text;
        Employee: Record Employee;
        HumanResourcesSetup: Record "Human Resources Setup";
        UserSetup: Record "User Setup";
        GeneratedLeaveTypeString: Text;
        GeneratedLeaveBalancestring: Text;
        CountNoEmployees: Integer;
        CombinedGeneratedString: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        LeaveCalender: Record "Leave Calendar";
        LeaveTypes: Record "Leave Types";
        LeaveLedgerEntries: Record "Leave Ledger Entries";
        AccrueLeaveDays: Codeunit "Accrue Leave Days";
}

