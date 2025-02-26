codeunit 52203444 "Dependants Reminders"
{

    trigger OnRun()
    begin
        UserSetup.Reset();
        UserSetup.SetRange("Is HR Admin", true);
        if UserSetup.FindFirst() then begin
            repeat
                IanSendRemiderToHr(UserSetup."Employee No.");
                IanSendRemiderToHrOneMonth(UserSetup."Employee No.");
            until UserSetup.Next = 0;
        end;
    end;

    var
        UserSetup: Record "User Setup";

    local procedure IanGetDependantsWhoGetsTo21(EmpNo: Code[20]): Text
    var
        Employee: Record Employee;
        TextToReturn: Text;
        HrNotificationSetup: Record "Hr Notification Setup";
        EmployeeCount: Integer;
        EmployeeDepandants: Record "Employee Depandants";
        HumanResourcesSetup: Record "Human Resources Setup";
    begin
        HrNotificationSetup.Get;
        HumanResourcesSetup.Get;
        Employee.Reset();
        Employee.SetRange(Status, Employee.Status::Active);
        Employee.SetFilter("Type of Employee", '=%1|=%2', Employee."Type of Employee"::Contract
                                                       , Employee."Type of Employee"::"Expertriate-Payable");
        if Employee.FindFirst() then begin
            EmployeeCount := 0;
            repeat
                EmployeeDepandants.Reset();
                EmployeeDepandants.SetRange("Employee No.", Employee."No.");
                EmployeeDepandants.SetFilter("Date of Birth", '<>%1', 0D);
                if EmployeeDepandants.FindFirst() then begin
                    repeat
                        if (Today+ 90)= CalcDate(HumanResourcesSetup."Dependant Age Limit", EmployeeDepandants."Date of Birth") then begin
                            EmployeeCount += 1;
                            TextToReturn += '<br>' + Format(EmployeeCount) + '. ' + Employee."No." + ' Dependant : ' + EmployeeDepandants."Full Name";
                        end;
                    until EmployeeDepandants.Next = 0;
                end;
            until Employee.Next = 0;
        end;

        exit(TextToReturn);
    end;

    local procedure IanSendRemiderToHr(EmpNo: Code[20])
    var
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAdress: Text;
        Recepient: list of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        HrNotificationSetup: Record "Hr Notification Setup";
        IsObjectiveSet: Boolean;
        EmployeeList: Text;
    begin
        Clear(Recepient);
        if Employee.Get(EmpNo) then begin
            EmployeeList := IanGetDependantsWhoGetsTo21(EmpNo);
            if EmployeeList <> '' then begin
                Recepient.Add(Employee."Company E-Mail");
                Subject := 'Medical Dependants Turning 21';
                Body := 'Hello!<br><br> This is to remind you that the following employees medical dependants are turning 21 in 3 months time ' +
                      EmployeeList + ' <br>' +
                      ' <br>System generated email';
                IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
            end;
        end;
    end;
    local procedure IanGetDependantsWhoGetsTo21OneMonth(EmpNo: Code[20]): Text
    var
        Employee: Record Employee;
        TextToReturn: Text;
        HrNotificationSetup: Record "Hr Notification Setup";
        EmployeeCount: Integer;
        EmployeeDepandants: Record "Employee Depandants";
        HumanResourcesSetup: Record "Human Resources Setup";
    begin
        HrNotificationSetup.Get;
        HumanResourcesSetup.Get;
        Employee.Reset();
        Employee.SetRange(Status, Employee.Status::Active);
        Employee.SetFilter("Type of Employee", '=%1|=%2', Employee."Type of Employee"::Contract
                                                       , Employee."Type of Employee"::"Expertriate-Payable");
        if Employee.FindFirst() then begin
            EmployeeCount := 0;
            repeat
                EmployeeDepandants.Reset();
                EmployeeDepandants.SetRange("Employee No.", Employee."No.");
                EmployeeDepandants.SetFilter("Date of Birth", '<>%1', 0D);
                if EmployeeDepandants.FindFirst() then begin
                    repeat
                        if (Today+ 30)= CalcDate(HumanResourcesSetup."Dependant Age Limit", EmployeeDepandants."Date of Birth") then begin
                            EmployeeCount += 1;
                            TextToReturn += '<br>' + Format(EmployeeCount) + '. ' + Employee."No." + ' Dependant : ' + EmployeeDepandants."Full Name";
                        end;
                    until EmployeeDepandants.Next = 0;
                end;
            until Employee.Next = 0;
        end;

        exit(TextToReturn);
    end;

    local procedure IanSendRemiderToHrOneMonth(EmpNo: Code[20])
    var
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAdress: Text;
        Recepient: list of [Text];
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        HrNotificationSetup: Record "Hr Notification Setup";
        IsObjectiveSet: Boolean;
        EmployeeList: Text;
    begin
        Clear(Recepient);
        if Employee.Get(EmpNo) then begin
            EmployeeList := IanGetDependantsWhoGetsTo21Onemonth(EmpNo);
            if EmployeeList <> '' then begin
                Recepient.Add(Employee."Company E-Mail");
                Subject := 'Medical Dependants Turning 21';
                Body := 'Hello!<br><br> This is to remind you that the following employees medical dependants are turning 21 in a months time ' +
                      EmployeeList + ' <br>' +
                      ' <br>System generated email';
                IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
            end;
        end;
    end;
}

