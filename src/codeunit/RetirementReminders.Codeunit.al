codeunit 52203483 "Retirement Reminders"
{

    trigger OnRun()
    begin
        IanGetEmployeesWhoAreRetiring(true, false, false);
        IanGetEmployeesWhoAreRetiring(false, true, false);
        IanGetEmployeesWhoAreRetiring(false, false, true);
    end;

    local procedure IanGetEmployeesWhoAreRetiring(IsFirstReminder: Boolean; IsSecondReminder: Boolean; IsThirdReminder: Boolean)
    var
        Employee: Record Employee;
        TextToReturn: Text;
        HrNotificationSetup: Record "Hr Notification Setup";
        EmployeeCount: Integer;
        HumanResourcesSetup: Record "Human Resources Setup";
        FormulaToUse: DateFormula;
    begin
        HrNotificationSetup.Get;
        HumanResourcesSetup.Get;
        Employee.Reset();
        Employee.SetRange("Probation Status", Employee."Probation Status"::Confirmed);
        Employee.SetRange(Status, Employee.Status::Active);
        Employee.SetRange("Long Term", true);
        Employee.SetFilter("Birth Date", '<>%1', 0D);
        Employee.SetFilter("Type of Employee", '=%1|=%2', Employee."Type of Employee"::Contract
                                                       , Employee."Type of Employee"::"Expertriate-Payable");
        if Employee.FindFirst() then begin
            EmployeeCount := 0;
            repeat
                if IsFirstReminder then
                    FormulaToUse := HrNotificationSetup."Retirement 1st Reminder";
                if IsSecondReminder then
                    FormulaToUse := HrNotificationSetup."Retirement 2nd Reminder";
                if IsThirdReminder then
                    FormulaToUse := HrNotificationSetup."Retirement 3rd Reminder";
                if CalcDate(FormulaToUse, CalcDate(HumanResourcesSetup."Retirement Age", Employee."Birth Date")) = Today then begin
                    IanSendSendRemiderRetiringEmployees(Employee."No.", FormulaToUse);
                end;
            until Employee.Next = 0;
        end;
    end;

    local procedure IanSendSendRemiderRetiringEmployees(EmpNo: Code[20]; FormulaUsed: DateFormula)
    var
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAdress: Text;
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        Employee: array[2] of Record Employee;
        HrNotificationSetup: Record "Hr Notification Setup";
        IsObjectiveSet: Boolean;
        EmployeeList: Text;
        HRDates: Codeunit "HR Dates";
        UserSetup: Record "User Setup";
        CCRecepient: List of [Text];
        BCCRecepient: List of [Text];
        EmailMessage: Codeunit "Email Message";
        Mail: Codeunit Email;
    begin
        if Employee[1].Get(EmpNo) then begin
            Clear(Recepient);
            Clear(CCRecepient);
            Clear(BCCRecepient);
            Recepient.Add(Employee[1]."Company E-Mail");
            Subject := 'Retirement Headers';
            Body := 'Dear ' + Employee[1]."First Name" + '<br><br>' +
                  'This is to remind you that you will be retiring in the next ' + Format(HRDates.DetermineAge(Today, CalcDate(FormulaUsed, Today))) + '.<br><br>' +
                  'Please make any necessary arrangements if need be <br><br>' +
                  ' <br>Regards,<br>HR Department';
            if Employee[2].Get(Employee[1]."Manager No.") then
                CCRecepient.Add(Employee[2]."Company E-Mail");
            UserSetup.Reset();
            UserSetup.SetRange("Retirement Notification", true);
            UserSetup.SetFilter("E-Mail", '<>%1', '');
            if UserSetup.FindFirst() then begin
                repeat
                    CCRecepient.Add(UserSetup."E-Mail");
                until UserSetup.Next = 0;
            end;
            EmailMessage.Create(Recepient, Subject, Body,true,CCRecepient, BCCRecepient);
            Mail.Send(EmailMessage);
           // IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
        end;
    end;
}

