codeunit 52203485 "Supervisor Automatic Emails"
{

    trigger OnRun()
    begin
        GrantApprovers.Reset();
        GrantApprovers.SetFilter(Level, '=%1|=%2', GrantApprovers.Level::"Line Manager", GrantApprovers.Level::OverView);
        if GrantApprovers.FindSet then begin
            repeat
                if GrantApprovers.Level in [GrantApprovers.Level::"Line Manager"] then
                    IanSendFirstRemiderForObjectiveSetting(GrantApprovers."Emp No", true, false);
                if GrantApprovers.Level in [GrantApprovers.Level::"Line Manager"] then
                    IanSendFirstRemiderForObjectiveSetting(GrantApprovers."Emp No", false, true);
                if GrantApprovers.Level in [GrantApprovers.Level::"Line Manager"] then
                    IanSendRemiderForObjectivesNotSet(GrantApprovers."Emp No", true, false);
                if GrantApprovers.Level in [GrantApprovers.Level::OverView] then
                    IanSendRemiderForObjectivesNotSet(GrantApprovers."Emp No", false, true);
            until GrantApprovers.Next = 0;
        end;
    end;

    var
        Employee: Record Employee;
        GrantApprovers: Record "Grant Approvers";

    local procedure IanSendFirstRemiderForObjectiveSetting(EmpNo: Code[20]; IsLine: Boolean; IsOverview: Boolean)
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
        if Employee.Get(EmpNo) then begin
            EmployeeList := IanGetEmployeesWhoJoined(EmpNo, IsLine, IsOverview);
            if EmployeeList <> '' then begin
                Recepient.add(Employee."Company E-Mail");
                Subject := 'Probation objectives setting';
                Body := 'Hello!<br><br> This is to notify you that the below employee(s) joined the program seven (7) days ' +
                      'ago and are required to set their three (3) months probation objectives in the system. ' +
                      '<br><br> Please note the objectives are to be submitted within the first month.' +
                      '<br><br> The staff also has a level of responsibility for health and safety while on duty.' +
                      'These roles should be emphasized in the set objectives <br>' +
                      EmployeeList + ' <br>' +
                      ' <br>HR';
                IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
            end;
        end;
    end;

    local procedure IanGetEmployeesWhoJoined(ManagerNo: Code[20]; IsLine: Boolean; IsOverView: Boolean): Text
    var
        Employee: Record Employee;
        TextToReturn: Text;
        HrNotificationSetup: Record "Hr Notification Setup";
        EmployeeCount: Integer;
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAdress: Text;
        Recepient: list of [Text];
        Subject: Text;
        Body: Text;
    begin
        HrNotificationSetup.Get;
        Employee.Reset();
        if IsLine then
            Employee.SetRange("Manager No.", ManagerNo);
        if IsOverView then
            Employee.SetRange("Overview Manager", ManagerNo);
        Employee.SetRange("Probation Status", Employee."Probation Status"::"On Probation");
        Employee.SetFilter("Employment Date", '<>%1', 0D);
        Employee.SetFilter("Type of Employee", '=%1|=%2', Employee."Type of Employee"::Contract
                                                       , Employee."Type of Employee"::"Expertriate-Payable");
        if Employee.FindFirst() then begin
            EmployeeCount := 0;
            repeat
                if CalcDate(HrNotificationSetup."Probation Appraisal Reminder", Employee."Employment Date") = Today then begin
                    Recepient.add(Employee."Company E-Mail");
                    ;
                    Subject := 'Probation objectives setting';
                    Body := 'Hello!<br><br> This is to notify you that you joined the program seven (7) days ' +
                          'ago and you are required to set your three (3) months probation objectives in the system. ' +
                          '<br><br> Please note the objectives are to be submitted within the first month.' +
                          '<br><br> You also have a level of responsibility for health and safety while on duty.' +
                          'These roles should be emphasized in the set objectives <br>' +
                          ' <br>' +
                          ' <br>HR';
                    IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
                    EmployeeCount += 1;
                    TextToReturn += '<br>' + Format(EmployeeCount) + '. ' + Employee."Full Name";
                end;
            until Employee.Next = 0;
        end;

        exit(TextToReturn);
    end;

    local procedure IanGetEmployeesWhoHaventSubmitedAppraisal(ManagerNo: Code[20]; IsLine: Boolean; IsOverview: Boolean): Text
    var
        Employee: Record Employee;
        TextToReturn: Text;
        HrNotificationSetup: Record "Hr Notification Setup";
        EmployeeCount: Integer;
    begin
        HrNotificationSetup.Get;
        Employee.Reset();
        if IsLine then
            Employee.SetRange("Manager No.", ManagerNo);
        if IsOverview then
            Employee.SetRange("Overview Manager", ManagerNo);
        Employee.SetFilter("Employment Date", '<>%1', 0D);
        if Employee.FindFirst() then begin
            EmployeeCount := 0;
            repeat
                if CalcDate(HrNotificationSetup."Objective Submission", Employee."Employment Date") = Today then begin
                    if not IanCheckIfObjectiveIsSubmitted(Employee."No.") then begin
                        EmployeeCount += 1;
                        TextToReturn += '<br>' + Format(EmployeeCount) + '. ' + Employee."Full Name";
                    end;
                end;
            until Employee.Next = 0;
        end;

        exit(TextToReturn);
    end;

    local procedure IanCheckIfObjectiveIsSubmitted(EmpNo: Code[20]): Boolean
    var
        AppraisalHeader: Record "Appraisal Header";
    begin
        AppraisalHeader.Reset();
        AppraisalHeader.SetRange("Employee No", EmpNo);
        AppraisalHeader.SetRange("New Employee", true);
        AppraisalHeader.SetFilter("Goal Setting Status", '=%1|=%2|=%3', AppraisalHeader."Goal Setting Status"::"Supervisor Level"
                                                                      , AppraisalHeader."Goal Setting Status"::"Overview Manager"
                                                                      , AppraisalHeader."Goal Setting Status"::Closed);
        exit(AppraisalHeader.FindFirst);
    end;

    local procedure IanSendRemiderForObjectivesNotSet(EmpNo: Code[20]; IsLine: Boolean; IsOverView: Boolean)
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
        if Employee.Get(EmpNo) then begin
            EmployeeList := IanGetEmployeesWhoHaventSubmitedAppraisal(EmpNo, IsLine, IsOverView);
            if EmployeeList <> '' then begin
                Recepient.add(Employee."Company E-Mail");
                ;
                Subject := 'Probation Objective Setting';
                Body := 'Hello!<br><br> This is to remind you that the below employee(s) joined the program 14 days ago ' +
                      'and are yet to submit their probation objectives in the system<br><br>' +
                      'Please note the objectives are to be submitted within the first month.<br><br>' +
                      EmployeeList + ' <br>' +
                      ' <br>HR';
                IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
            end;
        end;
    end;
}

