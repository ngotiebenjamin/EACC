codeunit 52203449 "Expetriate Expiry Notification"
{

    trigger OnRun()
    begin
        UserSetup.Reset();
        UserSetup.SetRange("Work Permit Expiry", true);
        if UserSetup.FindSet then begin
            repeat
                EmployeeList := IanGetEmployeesWhosWorkPermitsAreExpiring();
                if EmployeeList <> '' then begin
                    if Employee.Get(UserSetup."Employee No.") then begin
                        Recepient.Add(Employee."Company E-Mail");
                        Subject := 'Expiring Permits';
                        Body := 'Hello!<br><br> This is to remind you that the following expertriate(s) work permits are expirying soon ' +
                              EmployeeList + ' <br>' +
                              ' <br>HR';
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            until UserSetup.Next = 0;
        end;

        IanGetEmployeesWhosWorkPermitsAreExpiringToday();
    end;

    var
        IanSoftFactory: Codeunit IanSoftFactory;
        UserSetup: Record "User Setup";
        WorkPermits: Record "Work Permits";
        EmployeeList: Text;
        SenderAddress: Text;
        SenderName: Text;
        Recepient: List of [Text];
        Body: Text;
        Subject: Text;
        Employee: Record Employee;

    local procedure IanGetEmployeesWhosWorkPermitsAreExpiring(): Text
    var
        Employee: Record Employee;
        TextToReturn: Text;
        HrNotificationSetup: Record "Hr Notification Setup";
        EmployeeCount: Integer;
        AppraisalHeader: Record "Appraisal Header";
        AppraisalCalender: Record "Appraisal Calender";
    begin
        HrNotificationSetup.Get;

        Employee.Reset();
        Employee.SetFilter("Type of Employee", '=%1|=%2', Employee."Type of Employee"::"Expertriate-Non-Payable"
                                                       , Employee."Type of Employee"::"Expertriate-Payable");
        if Employee.FindFirst() then begin
            EmployeeCount := 0;
            repeat
                WorkPermits.Reset();
                WorkPermits.SetRange("Employee No", Employee."No.");
                WorkPermits.SetRange("Permit Status", WorkPermits."Permit Status"::Active);
                if WorkPermits.FindFirst() then begin
                    if CalcDate(HrNotificationSetup."Expetriates Permits Expiry", Today) = WorkPermits."Expiry Date" then begin
                        EmployeeCount += 1;
                        TextToReturn += '<br>' + Format(EmployeeCount) + '. ' + Employee."Full Name";
                        Recepient.Add(Employee."Company E-Mail");
                        Subject := 'Expiring Permit';
                        Body := 'Hello!<br><br> This is to remind you that your work permit is expirying soon ' +
                              ' <br>HR';
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    end;
                end;
            until Employee.Next = 0;
        end;

        exit(TextToReturn);
    end;

    local procedure IanGetEmployeesWhosWorkPermitsAreExpiringToday(): Text
    var
        Employee: Record Employee;
        TextToReturn: Text;
        HrNotificationSetup: Record "Hr Notification Setup";
        EmployeeCount: Integer;
        AppraisalHeader: Record "Appraisal Header";
        AppraisalCalender: Record "Appraisal Calender";
    begin
        HrNotificationSetup.Get;

        Employee.Reset();
        Employee.SetFilter("Type of Employee", '=%1|=%2', Employee."Type of Employee"::"Expertriate-Non-Payable"
                                                       , Employee."Type of Employee"::"Expertriate-Payable");
        if Employee.FindFirst() then begin
            EmployeeCount := 0;
            repeat
                WorkPermits.Reset();
                WorkPermits.SetRange("Employee No", Employee."No.");
                WorkPermits.SetRange("Permit Status", WorkPermits."Permit Status"::Active);
                if WorkPermits.FindFirst() then begin
                    if WorkPermits."Expiry Date" = Today then begin
                        WorkPermits."Permit Status" := WorkPermits."Permit Status"::Expired;
                        WorkPermits.Modify(true);
                    end;
                end;
            until Employee.Next = 0;
        end;

        exit(TextToReturn);
    end;
}

