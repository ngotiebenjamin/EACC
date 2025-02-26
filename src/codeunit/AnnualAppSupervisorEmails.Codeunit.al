codeunit 52203427 "Annual App Supervisor Emails"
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
        Recepient: List of [Text];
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
                Recepient.Add(Employee."Company E-Mail");
                Subject := 'Annual Objective Setting';
                Body := 'Hello!<br><br> This is to remind you that the following employees have not submitted their annual objectives for approval <br>' +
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
        AppraisalHeader: Record "Appraisal Header";
        AppraisalCalender: Record "Appraisal Calender";
    begin
        HrNotificationSetup.Get;
        AppraisalCalender.Reset();
        AppraisalCalender.SetRange("Current Calender", true);
        AppraisalCalender.findfirst();
        Employee.Reset();
        if IsLine then
            Employee.SetRange("Manager No.", ManagerNo);
        if IsOverView then
            Employee.SetRange("Overview Manager", ManagerNo);
        Employee.SetRange("Probation Status", Employee."Probation Status"::Confirmed);
        Employee.SetRange("Long Term", true);
        Employee.SetFilter("Employment Date", '<>%1', 0D);
        Employee.SetFilter("Type of Employee", '=%1|=%2', Employee."Type of Employee"::Contract
                                                       , Employee."Type of Employee"::"Expertriate-Payable");
        if Employee.FindFirst() then begin
            EmployeeCount := 0;
            repeat
                AppraisalHeader.Reset();
                AppraisalHeader.SetRange("Employee No", Employee."No.");
                AppraisalHeader.SetRange("Goal Setting Status", AppraisalHeader."Goal Setting Status"::New);
                AppraisalHeader.SetRange("Appraisal Period", AppraisalCalender."Calendar Code");
                if AppraisalHeader.FindFirst() then begin
                    if CalcDate(HrNotificationSetup."Annual Objectives Supervisor", Today) = AppraisalHeader."Goal Setting End Date" then begin
                        EmployeeCount += 1;
                        TextToReturn += '<br>' + Format(EmployeeCount) + '. ' + Employee."Full Name";
                    end;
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
        AppraisalHeader: Record "Appraisal Header";
        AppraisalCalender: Record "Appraisal Calender";
        DateformulaToUse: Date;
    begin
        HrNotificationSetup.Get;
        AppraisalCalender.Reset();
        AppraisalCalender.SetRange("Current Calender", true);
        AppraisalCalender.findfirst();
        Employee.Reset();
        if IsLine then
            Employee.SetRange("Manager No.", ManagerNo);
        if IsOverview then
            Employee.SetRange("Overview Manager", ManagerNo);
        Employee.SetRange("Probation Status", Employee."Probation Status"::Confirmed);
        Employee.SetRange("Long Term", true);
        Employee.SetFilter("Employment Date", '<>%1', 0D);
        Employee.SetFilter("Type of Employee", '=%1|=%2', Employee."Type of Employee"::Contract
                                                       , Employee."Type of Employee"::"Expertriate-Payable");
        if Employee.FindFirst() then begin
            EmployeeCount := 0;
            repeat
                AppraisalHeader.Reset();
                AppraisalHeader.SetRange("Employee No", Employee."No.");
                AppraisalHeader.SetRange("Goal Setting Status", AppraisalHeader."Goal Setting Status"::New);
                AppraisalHeader.SetRange("Appraisal Period", AppraisalCalender."Calendar Code");
                if AppraisalHeader.FindFirst() then begin
                    if CalcDate(HrNotificationSetup."Annual Supervisor Follow Up", Today) = AppraisalHeader."Goal Setting End Date" then begin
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
        Recepient: List of [Text];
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
                Recepient.Add(Employee."Company E-Mail");
                Subject := 'Annual Objective Setting';
                Body := 'Hello!<br><br> This is to remind you that the following employees have not submitted their annual objective setting for approval <br><br>' +
                      EmployeeList + ' <br>' +
                      ' <br>HR';
                IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
            end;
        end;
    end;
}

