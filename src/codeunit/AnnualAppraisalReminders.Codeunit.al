codeunit 52203426 "Annual Appraisal Reminders"
{

    trigger OnRun()
    var
        Employee: Record Employee;
    begin
        SendReminderToSetObjectives();



    end;

    var
        AppraisalHeader: Record "Appraisal Header";

    Procedure SendReminderToSetObjectives()
    var
        AppraisalCalendar: Record "Appraisal Calender";
        Emp: Record Employee;
        AppraisalHeader: Record "Appraisal Header";
        HrNotificationSetup: Record "Hr Notification Setup";
        ListofPeriods: List of [Text];
        Periods: Text;
        DateToSend: Date;
        period: Text;
        Items: Text;
        PeriodText: Text;
    begin
        PeriodText := '';
        HrNotificationSetup.Get();
        PeriodText := HrNotificationSetup."Target Setting Reminder";
        ListofPeriods := PeriodText.Split(',');
        AppraisalCalendar.Reset();
        AppraisalCalendar.SetRange(Closed, false);
        AppraisalCalendar.SetRange(initialized, true);
        if AppraisalCalendar.FindSet() then begin
            repeat
                foreach period in ListofPeriods do begin
                    DateToSend := CalcDate(Period, AppraisalCalendar."Period Start Date");
                    if DateToSend = Today then begin
                        AppraisalHeader.Reset();
                        AppraisalHeader.SetRange("Calender Code", AppraisalCalendar."Calendar Code");
                        AppraisalHeader.SetRange("Goal Setting Status", AppraisalHeader."Goal Setting Status"::New);
                        if AppraisalHeader.FindSet() then begin
                            repeat
                                if Emp.Get(AppraisalHeader."Employee No") then begin
                                    if Emp."Company E-Mail" <> '' then
                                        IanSendObjectiveReminder(Emp, AppraisalCalendar."Calendar Description", AppraisalCalendar."Goal Setting End Date");
                                end;
                            until AppraisalHeader.Next() = 0;
                        end;
                    end;
                end;
            until AppraisalCalendar.Next() = 0;
        end;
    end;

    Procedure RemindHRToInitializeAppraisal()
    var
        AppraisalCalendar: Record "Appraisal Calender";
        HrNotificationSetup: Record "Hr Notification Setup";
        ListofPeriods: List of [Text];
        Periods: Text;
        DateToSend: Date;
        period: Text;
        PeriodText: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        UserSetUp: Record "User Setup";
        ToRecepient: List of [Text];
        CCRecepient: List of [Text];
        BCCRecepient: List of [Text];
        Mail: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        Body: Text;
        Subject: Text;
    begin
        HrNotificationSetup.Get();
        PeriodText := HrNotificationSetup."App Initialization Reminder";
        ListofPeriods := PeriodText.Split(',');
        AppraisalCalendar.Reset();
        AppraisalCalendar.SetRange(Closed, false);
        AppraisalCalendar.SetRange(initialized, false);
        if AppraisalCalendar.FindSet() then begin
            repeat
                foreach period in ListofPeriods do begin
                    DateToSend := CalcDate(period, AppraisalCalendar."Period Start Date");
                    if DateToSend = Today then begin
                        UserSetUp.Reset();
                        UserSetUp.SetRange("Perfomance Management", true);
                        UserSetUp.SetFilter("E-Mail", '<>%1','');
                        if UserSetUp.FindSet() then begin
                            repeat
                                if UserSetUp."User ID" <> '' then begin
                                    ToRecepient.add(UserSetUp."E-Mail");
                                end;
                            until UserSetUp.Next() = 0;
                        end;
                        Subject := 'Appraisal Initialization Reminder';
                        Body := 'Dear HR';
                        Body += 'This is to remind you to initialize the appraisal for the performance period ' + AppraisalCalendar."Calendar Description" +
                              ' which starts on ' + IanSoftFactory.FormatDateWithOrdinal(AppraisalCalendar."Period Start Date") +
                              ' and ends on ' + IanSoftFactory.FormatDateWithOrdinal(AppraisalCalendar."Period End Date");
                        Body += IanSoftFactory.GetHRMailFooter(true);
                        EmailMessage.Create(ToRecepient, Subject, Body, true);
                        Mail.Send(EmailMessage);
                    end;
                end;
            until AppraisalCalendar.Next() = 0;
        END;
    end;

    local procedure IanSendObjectiveReminder(Emp: Record Employee; AppraisalCalendar: Text[70]; EndDate: Date)
    var
        CCRecepient: List of [Text];
        BCCRecepient: List of [Text];
        ToRecepient: List of [Text];
        Mail: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        Body: Text;
        Subject: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        Clear(CCRecepient);
        Clear(BCCRecepient);
        Clear(ToRecepient);
        ToRecepient.Add(Emp."Company E-Mail");
        Subject := 'Target Setting Reminder';
        Body := 'Dear ' + Format(Emp."First Name") +
              '<br><br> This is to remind you that the target setting for the performance period ' + AppraisalCalendar + ' is ongoing and ends on ' + IanSoftFactory.FormatDateWithOrdinal(EndDate) +
              '<br><br>Kindly set your targets on the Employee Self Service Portal (ESS) under Performance Management.';
        Body += IansoftFactory.GetHRMailFooter(true);
        EmailMessage.Create(ToRecepient, Subject, Body, true);
        Mail.Send(EmailMessage);
    end;

    local procedure IanSendMidYearReviewReminder(EmpNo: Code[20]; StartDate: Date; EndDate: Date)
    var
        Employee: Record Employee;
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if Employee.Get(EmpNo) then begin
            Recepient.Add(Employee."Company E-Mail");
            Subject := 'Mid Year Appraisal Review';
            Body := 'Dear ' + Format(Employee."First Name") +
                  '<br><br> This is to remid you that Mid year review starts on ' + Format(StartDate) +
                  'and ends on ' + Format(EndDate) + ' <br>If you have done your review kindly ignore ' +
                  '<br><br> Regards<br>Human Resources Department';
            IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
        end;
    end;

    local procedure IanSendEndYearReviewReminder(EmpNo: Code[20]; StartDate: Date; EndDate: Date)
    var
        Employee: Record Employee;
        SenderName: Text;
        SenderAddress: Text;
        Recepient: List of [Text];
        Body: Text;
        Subject: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
    begin
        if Employee.Get(EmpNo) then begin
            Recepient.Add(Employee."Company E-Mail");
            Subject := 'PMS END YEAR REVIEW FOR THE YEAR 2022/2023';
            Body := 'Dear ' + Format(Employee."First Name") +
                  '<br><br> This is to remind you that the 2022/23 PMS End-Year review evaluations will commence on 1st July 2023 to end on 31st August 2023.' +
                  '<br><br>Kindly familiarize yourself with the Stepwise End-Year review process guides which are now available on the ESS under ESS Manuals.' +
                  '<br><br>You can confirm your PMS review status on the ESS dashboard under- Current Performance Appraisal status' +
                  '<br><br>Regards,' +
                  '<br><br>HR Department';
            IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
        end;
    end;
}

