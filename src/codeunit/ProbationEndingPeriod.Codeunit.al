codeunit 52203479 "Probation Ending Period"
{

    trigger OnRun()
    begin
        NotifyOnProbationEndingPeriod();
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
        GeneratedEmployeeNoString: Text;
        GeneratedEmployeeNameString: Text;
        CountNoEmployees: Integer;
        CombinedGeneratedString: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        HODtoCC: Text;

    Procedure NotifyOnProbationEndingPeriod()
    var
        Emp: Record Employee;
        LineManager: Record Employee;
        CCRecipients: List of [Text];
        BCCRecipients: List of [Text];
        ToRecipients: List of [Text];
        EmailMessage: Codeunit "Email Message";
        Email: Codeunit Email;
        Subject: Text;
        Body: Text;
        UserSetup: Record "User Setup";
        IansoftFactory: Codeunit IanSoftFactory;
        HumanResourcesSetup: Record "Human Resources Setup";
        PeriodText: Text;
        ListofPeriods: List of [Text];
        Period: Text;
        ProbationEndDate: Date;
        Past: Boolean;
        Present: Boolean;
    begin
        Body := '';
        Subject := '';
        Clear(ToRecipients);
        Clear(CCRecipients);
        Clear(BCCRecipients);
        ProbationEndDate := 0D;
        HumanResourcesSetup.Get();
        PeriodText := HumanResourcesSetup."Probation Notifications";
        ListofPeriods := PeriodText.Split(',');
        foreach period in ListofPeriods do begin
            ProbationEndDate := CalcDate(Period, Today);
            Emp.Reset();
            Emp.SetRange("End of Probation Period", ProbationEndDate);
            if Emp.FindSet() then begin
                repeat
                    Body := '';
                    Subject := '';
                    Clear(ToRecipients);
                    Clear(CCRecipients);
                    Clear(BCCRecipients);
                    if ProbationEndDate < Today then
                        Past := true;
                    if ProbationEndDate = Today then
                        Present := true;
                    Subject := 'Probation Period Expiry';
                    if Past then begin
                        Body := 'Dear ' + Emp."Full Name" + ', ' + 'This is to remind you that your probation period is due to expire on ' + Format(ProbationEndDate) + '.';
                        Body += 'Human Resources Department will be reaching out for appraisal process.';
                    end;
                    if (not Past) and (Present) then begin
                        Body := 'Dear ' + Emp."Full Name" + ', ' + 'This is to remind you that your probation period has expires today ' + Format(ProbationEndDate) + '.';
                    end;
                    if (not Past) and (not Present) then begin
                        Body := 'Dear ' + Emp."Full Name" + ', ' + 'This is to remind you that your probation period  expired on ' + Format(ProbationEndDate) + '.';
                    end;
                    Body += '<br> Thank you. <br>';
                    Body += IansoftFactory.GetHRMailFooter(true);
                    ToRecipients.Add(Emp."E-Mail");
                    if LineManager.Get(Emp."Manager No.") then
                        CCRecipients.Add(LineManager."E-Mail");
                    UserSetup.Reset();
                    UserSetup.SetRange("Perfomance Management", true);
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
                until Emp.Next() = 0;
            end;
        end;
    end;
    //Original code on the OnRun() trigger. Commented out by Kelly to avoid confusion
    Procedure Archive()
    begin
        HumanResourcesSetup.Get;

        Employee.Reset();
        Employee.SetRange("End of Probation Period", CalcDate(HumanResourcesSetup."Probation Notifications", Today));
        if Employee.FindSet then begin
            repeat
                GeneratedEmployeeNoString := '';
                GeneratedEmployeeNameString := '';
                GeneratedEmployeeNoString := Employee."No.";
                GeneratedEmployeeNameString := Employee."Full Name";
                CountNoEmployees += 1;
                CombinedGeneratedString += Format(CountNoEmployees) + '. ' +
                                           '<b>Employee No. :</b>' + GeneratedEmployeeNoString + '. <b>Name: </b>' + GeneratedEmployeeNameString + '<br>';
                UserSetup.Reset();
                UserSetup.SetRange("Head of Department", Employee."Global Dimension 1 Code");
                if UserSetup.FindFirst() then
                    HODtoCC += UserSetup."E-Mail";
            until Employee.Next = 0;
            ;
        end;

        if CombinedGeneratedString <> '' then begin
            UserSetup.Reset();
            UserSetup.SetRange("Is HR Admin", true);
            if UserSetup.FindSet then begin
                repeat
                    Employee.Reset();
                    Employee.SetRange("No.", UserSetup."Employee No.");
                    if Employee.FindFirst() then begin
                        ReceiverName := Employee."Full Name";
                        Recipients.Add(UserSetup."E-Mail");
                        Recipients.Add(HODtoCC);
                    end;
                    Subject := 'Probation Period Expiry';
                    Body := 'Hello ' + Employee."Full Name" + '<br> The Following employee(s) probation periods are due to expire in <b>' +
                          Format(HumanResourcesSetup."Probation Notifications") + '(s)</b> Time<br> Kindly take them through confirmation appraisal and submit ' +
                          ' results by ' + Format(CalcDate('1W', Today)) +
                         CombinedGeneratedString + '<br> This is a system generated email please do not reply to it <br> Regards';
                    if CombinedGeneratedString <> '' then
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recipients, Subject, Body);
                until UserSetup.Next = 0;
            end;
        end;
    end;
}

