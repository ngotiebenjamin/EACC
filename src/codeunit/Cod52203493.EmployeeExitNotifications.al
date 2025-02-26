codeunit 52203493 "Employee Exit Notifications"
{
    trigger OnRun()
    begin

    end;

    Procedure NotifyEmployeeonExit()
    var
        HRNotificationSetup: Record "Hr Notification Setup";
        Emp: Record Employee;
        EmployeeExit: Record "Employee Exit";
        PeriodText: Text;
        ListofPeriods: List of [Text];
        Period: Text;
        ExitDate: Date;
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
        PeriodText := '';
        Clear(ListofPeriods);
        HRNotificationSetup.Get();
        PeriodText := HRNotificationSetup."Employee Exit Not. Period";
        ListofPeriods := PeriodText.Split(',');
        foreach period in ListofPeriods do begin
            ExitDate := CalcDate(Period, Today);
            EmployeeExit.Reset();
            EmployeeExit.SetRange(Status, EmployeeExit.Status::Approved);
            EmployeeExit.SetRange("Date of Exit", ExitDate);
            if EmployeeExit.FindSet() then begin
                repeat
                    Body := '';
                    Subject := '';
                    Emp.Get(EmployeeExit."Employee No");
                    Clear(ToRecipients);
                    Clear(CCRecipients);
                    Clear(BCCRecipients);
                    Subject := 'Employee Exit Notification';
                    Body := 'Dear ' + Emp."Full Name" + ', ' + 'This is to remind you of approved exit ' + EmployeeExit."Exit No" + '. Your last working day is ' + Format(ExitDate) + '.';
                    Body += 'Please ensure that you have completed all the necessary handover procedures before your last working day.';
                    Body += '<br> Thank you. <br>';
                    Body += IansoftFactory.GetHRMailFooter(true);
                    ToRecipients.Add(Emp."E-Mail");
                    UserSetup.Reset();
                    UserSetup.SetRange("Contract Management", true);
                     UserSetup.SetFilter("E-Mail", '<>%1', '');
                    if UserSetup.FindSet() then begin
                        repeat
                            if UserSetup."E-Mail" <> '' then begin
                                CCRecipients.add(UserSetup."E-Mail");
                            end;

                        until UserSetup.Next() = 0;
                    end;
                    EmailMessage.Create(ToRecipients, Subject, Body, true, CCRecipients, BCCRecipients);
                    Email.Send(EmailMessage);
                until EmployeeExit.Next = 0;
            end;
        end;
    end;
}
