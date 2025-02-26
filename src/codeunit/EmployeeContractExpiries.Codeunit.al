codeunit 52203447 "Employee Contract Expiries"
{

    trigger OnRun()
    var
        EmployeeChangeRequest: array[2] of Record "Employee Change Request";
        "No. Series": Codeunit "No. Series";
        HumanResourcesSetup: Record "Human Resources Setup";
        RequestNo: Code[20];
    begin


        IanCheckForExpiringContracts();
        IanCheckForContractsToActivate();
        IanDeactivateExitedEmployees();
        GrantApprovers.Reset();
        GrantApprovers.SetFilter(Level, '=%1|=%2', GrantApprovers.Level::"Line Manager", GrantApprovers.Level::"Grant Approver");
        if GrantApprovers.FindSet then begin
            repeat
                if GrantApprovers.Level in [GrantApprovers.Level::"Line Manager"] then
                    IanSendRemiderForShortTemEmployees(GrantApprovers."Emp No", true, false);
                if GrantApprovers.Level in [GrantApprovers.Level::"Grant Approver"] then
                    IanSendRemiderForShortTemEmployees(GrantApprovers."Emp No", false, true);
                if GrantApprovers.Level in [GrantApprovers.Level::"Line Manager"] then
                    IanSendSendRemiderForLongTerm(GrantApprovers."Emp No", true, false);
                if GrantApprovers.Level in [GrantApprovers.Level::"Grant Approver"] then
                    IanSendSendRemiderForLongTerm(GrantApprovers."Emp No", false, true);
            until GrantApprovers.Next = 0;
        end;

        GrantApprovers.Reset();
        GrantApprovers.SetFilter(Level, '=%1|=%2', GrantApprovers.Level::"Line Manager", GrantApprovers.Level::"Grant Approver");
        if GrantApprovers.FindSet then begin
            repeat
                if GrantApprovers.Level in [GrantApprovers.Level::"Line Manager"] then
                    IanSendRemiderForShortTemEmployeesReminder(GrantApprovers."Emp No", true, false);
                if GrantApprovers.Level in [GrantApprovers.Level::"Grant Approver"] then
                    IanSendRemiderForShortTemEmployeesReminder(GrantApprovers."Emp No", false, true);
                if GrantApprovers.Level in [GrantApprovers.Level::"Line Manager"] then
                    IanSendSendRemiderForLongTermReminder(GrantApprovers."Emp No", true, false);
                if GrantApprovers.Level in [GrantApprovers.Level::"Grant Approver"] then
                    IanSendSendRemiderForLongTermReminder(GrantApprovers."Emp No", false, true);
                if GrantApprovers.Level in [GrantApprovers.Level::"Line Manager"] then
                    IanSendSendRemiderForLongTermPolite(GrantApprovers."Emp No", true, false);
                if GrantApprovers.Level in [GrantApprovers.Level::"Grant Approver"] then
                    IanSendSendRemiderForLongTermPolite(GrantApprovers."Emp No", false, true);
            until GrantApprovers.Next = 0;
        end;

        UserSetup.Reset();
        UserSetup.SetRange("Contract Management", true);
        if UserSetup.FindFirst() then begin
            repeat
                IanSendRemiderForShortTemEmployeesReminder(UserSetup."Employee No.", false, false);
                IanSendSendRemiderForLongTermReminder(UserSetup."Employee No.", false, false);
            until UserSetup.Next = 0;
        end;

        UserSetup.Reset();
        UserSetup.SetRange("Contract Management", true);
        if UserSetup.FindFirst() then begin
            repeat
                IanSendRemiderForShortTemEmployees(UserSetup."Employee No.", false, false);
                IanSendSendRemiderForLongTerm(UserSetup."Employee No.", false, false);
                IanSendSendRemiderForLongTermPolite(UserSetup."Employee No.", false, false);
            until UserSetup.Next = 0;
        end;
    end;

    var
        Employee: Record Employee;
        GrantApprovers: Record "Grant Approvers";
        UserSetup: Record "User Setup";

    local procedure IanSendSendRemiderForLongTerm(EmpNo: Code[20]; IsLine: Boolean; IsOverview: Boolean)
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
            EmployeeList := IanGetEmployeesWhoContractAreExpiringLongTerm(EmpNo, IsLine, IsOverview);
            Clear(Recepient);
            if EmployeeList <> '' then begin
                Recepient.Add(Employee."Company E-Mail");
                Subject := 'Expiring Contracts';
                Body := 'Dear ' + Employee."First Name" + '<br><br>' +
                      'Please find below the list of staff in your Department whose contracts are due for expiry.<br>' +
                      'Please advise us on the renewal of the same in good time to enable timely communication to the <br>' +
                      'respective staff. <br><br>' +
                      EmployeeList + ' <br><br>' +
                      'Kindly note that if we do not receive any information on renewal by ' + Format(CalcDate('3M', Today)) +
                      ' We may have to issue end of contract notice to the staff without any further <br>' +
                      'reference to you.<br>' +
                      ' <br>Regards,<br>HR Department';
                IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
            end;
        end;
    end;


    local procedure IanSendSendRemiderForLongTermPolite(EmpNo: Code[20]; IsLine: Boolean; IsOverview: Boolean)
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
            EmployeeList := IanGetEmployeesWhoContractAreExpiringLongTermForReminder(EmpNo, IsLine, IsOverview);
            Clear(Recepient);
            if EmployeeList <> '' then begin
                Recepient.Add(Employee."Company E-Mail");
                Subject := 'Expiring Contracts';
                HrNotificationSetup.Get();
                Body := 'Dear ' + Employee."First Name" + '<br><br>' +
                      'Please find below the list of staff in your Department whose contracts are due for expiry on ' + IanSoftFactory.FormatDateWithOrdinal(CalcDate(Format(HrNotificationSetup."Contract Renewal Long"), Today)) + '.<br>' +
                      'Please advise us on the renewal of the same in good time to enable timely communication to the ' +
                      'respective staff. <br>' +
                      EmployeeList + ' <br><br>' +
                      'Kindly note that if we do not receive any information on renewal by ' + IanSoftFactory.FormatDateWithOrdinal(CalcDate('1M', Today)) +
                      ', we may have to issue end of contract notice to the staff without any further ' +
                      'reference to you.<br>' +
                      ' <br>Regards,<br>HR Department';
                IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
            end;
        end;
    end;


    local procedure IanGetEmployeesWhoContractAreExpiringLongTerm(ManagerNo: Code[20]; IsLine: Boolean; IsOverView: Boolean): Text
    var
        Employee: Record Employee;
        TextToReturn: Text;
        HrNotificationSetup: Record "Hr Notification Setup";
        EmployeeCount: Integer;
        EmployeeChangeRequest: array[2] of Record "Employee Change Request";
        "No. Series": Codeunit "No. Series";
        HumanResourcesSetup: Record "Human Resources Setup";
        RequestNo: Code[20];
    begin
        HrNotificationSetup.Get;
        Employee.Reset();
        Employee.SetRange("Serving Notice", false);
        if IsLine then
            Employee.SetRange("Manager No.", ManagerNo);
        if IsOverView then
            Employee.SetRange("Grant Approver", ManagerNo);
        Employee.SetRange("Probation Status", Employee."Probation Status"::Confirmed);
        Employee.SetRange("Long Term", true);
        Employee.SetRange(Status, Employee.Status::Active);
        Employee.SetFilter("Employment Date", '<>%1', 0D);
        Employee.SetFilter("Type of Employee", '=%1|=%2', Employee."Type of Employee"::Contract
                                                       , Employee."Type of Employee"::"Expertriate-Payable");
        if Employee.FindFirst() then begin
            EmployeeCount := 0;
            repeat
                Employee.CalcFields("Contract End Date");
                if CalcDate(HrNotificationSetup."Contract Renewal Long", Today) = Employee."Contract End Date" then begin
                    EmployeeCount += 1;
                    TextToReturn += '<br>' + Format(EmployeeCount) + '. ' + Employee."Full Name";
                end;
            until Employee.Next = 0;
        end;

        exit(TextToReturn);
    end;

    local procedure IanGetEmployeesWhoContractAreExpiringLongTermForReminder(ManagerNo: Code[20]; IsLine: Boolean; IsOverView: Boolean): Text
    var
        Employee: Record Employee;
        TextToReturn: Text;
        HrNotificationSetup: Record "Hr Notification Setup";
        EmployeeCount: Integer;
        EmployeeChangeRequest: array[2] of Record "Employee Change Request";
        "No. Series": Codeunit "No. Series";
        HumanResourcesSetup: Record "Human Resources Setup";
        DateTouse: Text[60];
        RequestNo: Code[20];
        DateFormulaCon: DateFormula;
        Ok: Boolean;
    begin
        HrNotificationSetup.Get;
        Employee.Reset();
        Employee.SetRange("Serving Notice", false);
        if IsLine then
            Employee.SetRange("Manager No.", ManagerNo);
        if IsOverView then
            Employee.SetRange("Grant Approver", ManagerNo);
        Employee.SetRange("Probation Status", Employee."Probation Status"::Confirmed);
        Employee.SetRange("Long Term", true);
        Employee.SetRange(Status, Employee.Status::Active);
        Employee.SetFilter("Employment Date", '<>%1', 0D);
        Employee.SetFilter("Type of Employee", '=%1|=%2', Employee."Type of Employee"::Contract
                                                       , Employee."Type of Employee"::"Expertriate-Payable");
        if Employee.FindFirst() then begin
            EmployeeCount := 0;
            repeat
                Employee.CalcFields("Contract End Date");
                ok := Evaluate(DateFormulaCon, Format(HrNotificationSetup."Contract Renewal Long") + '-23D');
                if CalcDate(DateFormulaCon, Today) = Employee."Contract End Date" then begin
                    EmployeeCount += 1;
                    TextToReturn += '<br>' + Format(EmployeeCount) + '. ' + Employee."Full Name";
                end;
            until Employee.Next = 0;
        end;

        exit(TextToReturn);
    end;




    local procedure IanSendRemiderForShortTemEmployees(EmpNo: Code[20]; IsLine: Boolean; IsOverView: Boolean)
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
            EmployeeList := IanGetEmployeesWhoContractAreExpiringShort(EmpNo, IsLine, IsOverView);
            Clear(Recepient);
            if EmployeeList <> '' then begin
                Recepient.Add(Employee."Company E-Mail");
                Subject := 'Expiring Contracts';
                Body := 'Dear !' + Employee."Full Name" + '<br><br>' +
                      'Please find below the list of staff in your Department whose contracts are due for expiry on. '+Format(CalcDate('2M', Today))+'<br>' +
                      'Please advise us on the renewal of the same in good time to enable timely communication to the <br>' +
                      'respective staff. <br><br>' +
                      EmployeeList + ' <br><br>' +
                      'Kindly note that if we do not receive any information on renewal by ' + Format(CalcDate('1M', Today)) +
                      'we may have to issue end of contract notice to the staff without any further <br>' +
                      'reference to you.<br>' +
                      ' <br>Regards,<br>HR Department';
                IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
            end;
        end;
    end;

    local procedure IanGetEmployeesWhoContractAreExpiringShort(ManagerNo: Code[20]; IsLine: Boolean; IsOverView: Boolean): Text
    var
        Employee: Record Employee;
        TextToReturn: Text;
        HrNotificationSetup: Record "Hr Notification Setup";
        EmployeeCount: Integer;
        EmployeeChangeRequest: array[2] of Record "Employee Change Request";
        "No. Series": Codeunit "No. Series";
        HumanResourcesSetup: Record "Human Resources Setup";
        RequestNo: Code[20];
        EmployeeExit: Record "Employee Exit";
    begin
        HrNotificationSetup.Get;
        Employee.Reset();
        if IsLine then
            Employee.SetRange("Manager No.", ManagerNo);
        if IsOverView then
            Employee.SetRange("Grant Approver", ManagerNo);
        Employee.SetRange("Probation Status", Employee."Probation Status"::Confirmed);
        Employee.SetFilter("Employee Status", '%1|%2', Employee."Employee Status"::Active, Employee."Employee Status"::OnLeave);
        Employee.SetRange("Long Term", false);
        Employee.SetRange(Status, Employee.Status::Active);
        Employee.SetFilter("Employment Date", '<>%1', 0D);
        Employee.SetFilter("Type of Employee", '%1|%2', Employee."Type of Employee"::Contract
                                                       , Employee."Type of Employee"::"Expertriate-Payable");
        if Employee.FindFirst() then begin
            EmployeeCount := 0;
            repeat
                Employee.CalcFields("Contract End Date");
                if CalcDate(HrNotificationSetup."Contract Renewal Short", Today) = Employee."Contract End Date" then begin
                    EmployeeExit.Reset();
                    EmployeeExit.SetFilter(Status, '%1|%2', EmployeeExit.Status::"Pending Approval", EmployeeExit.Status::Approved);
                    EmployeeExit.SetRange("Employee No", Employee."No.");
                    if not EmployeeExit.FindFirst() then begin
                        EmployeeCount += 1;
                        TextToReturn += '<br>' + Format(EmployeeCount) + '. ' + Employee."Full Name" + ', COC no is : ' + Format(RequestNo);
                    end;
                end;
            until Employee.Next = 0;
        end;

        exit(TextToReturn);
    end;

    local procedure "**************Reminder****************"()
    begin
    end;

    local procedure IanSendSendRemiderForLongTermReminder(EmpNo: Code[20]; IsLine: Boolean; IsOverview: Boolean)
    var
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAdress: Text;
        Recepient: Text;
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        HrNotificationSetup: Record "Hr Notification Setup";
        IsObjectiveSet: Boolean;
        EmployeeList: Text;
    begin
        /*SMTPMailSetup.GET;
        IF Employee.GET(EmpNo) THEN
          BEGIN
            EmployeeList:=IanGetEmployeesWhoContractAreExpiringLongTermReminder(EmpNo,IsLine,IsOverview);
            IF EmployeeList<>'' THEN
              BEGIN
                SenderAdress:=SMTPMailSetup."User ID";
                SenderName:=SMTPMailSetup."User ID";
                Recepient:=Employee."Company E-Mail";
                Subject:='Expiring Contracts';
                Body:='Hello!<br><br> This is to remind you that the following employees contracts are expirying in the next 7 days and no COCs has been initiated '+
                      EmployeeList+' <br>'+
                      ' <br>HR';
                IanSoftFactory.IanSendEmailWithoutAttachement(SenderName,SenderAdress,Recepient,Subject,Body);
               END;
          END;*/

    end;

    local procedure IanGetEmployeesWhoContractAreExpiringLongTermReminder(ManagerNo: Code[20]; IsLine: Boolean; IsOverView: Boolean): Text
    var
        Employee: Record Employee;
        TextToReturn: Text;
        HrNotificationSetup: Record "Hr Notification Setup";
        EmployeeCount: Integer;
        EmployeeExit: Record "Employee Exit";
    begin
        HrNotificationSetup.Get;
        Employee.Reset();
        if IsLine then
            Employee.SetRange("Manager No.", ManagerNo);
        if IsOverView then
            Employee.SetRange("Grant Approver", ManagerNo);
        Employee.SetRange("Probation Status", Employee."Probation Status"::Confirmed);
        Employee.SetFilter("Employee Status", '%1|%2', Employee."Employee Status"::Active, Employee."Employee Status"::OnLeave);
        Employee.SetRange("Long Term", true);
        Employee.SetFilter("Employment Date", '<>%1', 0D);
        Employee.SetFilter("Type of Employee", '=%1|=%2', Employee."Type of Employee"::Contract
                                                       , Employee."Type of Employee"::"Expertriate-Payable");
        if Employee.FindFirst() then begin
            EmployeeCount := 0;
            repeat
                if IanCheckIfCOChasNotBeenInitiated(Employee."No.") then begin
                    Employee.CalcFields("Contract End Date");
                    if CalcDate(HrNotificationSetup."COC Reminders", Today) = Employee."Contract End Date" then begin
                        EmployeeExit.Reset();
                        EmployeeExit.SetFilter(Status, '%1|%2', EmployeeExit.Status::Approved, EmployeeExit.Status::"Pending Approval");
                        EmployeeExit.SetRange("Employee No", Employee."No.");
                        if not EmployeeExit.FindFirst() then begin
                            EmployeeCount += 1;
                            TextToReturn += '<br>' + Format(EmployeeCount) + '. ' + Employee."Full Name";
                        end;
                    end;
                end;
            until Employee.Next = 0;
        end;

        exit(TextToReturn);
    end;

    local procedure IanSendRemiderForShortTemEmployeesReminder(EmpNo: Code[20]; IsLine: Boolean; IsOverView: Boolean)
    var
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAdress: Text;
        Recepient: Text;
        Subject: Text;
        Body: Text;
        Employee: Record Employee;
        HrNotificationSetup: Record "Hr Notification Setup";
        IsObjectiveSet: Boolean;
        EmployeeList: Text;
    begin
        /*SMTPMailSetup.GET;
        IF Employee.GET(EmpNo) THEN
          BEGIN
            EmployeeList:=IanGetEmployeesWhoContractAreExpiringShortReminder(EmpNo,IsLine,IsOverView);
            IF EmployeeList<>'' THEN
              BEGIN
                SenderAdress:=SMTPMailSetup."User ID";
                SenderName:=SMTPMailSetup."User ID";
                Recepient:=Employee."Company E-Mail";
                Subject:='Expiring Contracts';
                Body:='Dear !'+Employee."Full Name"+'<br><br>'+
                      'Please find below the list of staff in your Department whose contracts are due for expiry.<br>'+
                      'Please advise us on the renewal of the same in good time to enable timely communication to the <br>'+
                      'respective staff. <br><br>'+
                      EmployeeList+' <br><br>'+
                      'Kindly note that if we do not receive any information on renewal by '+FORMAT(CALCDATE('7D',TODAY))+
                      'we may have to issue end of contract notice to the staff without any further <br>'+
                      'reference to you.<br>'+
                      ' <br>Regards,<br>HR Department';
                IanSoftFactory.IanSendEmailWithoutAttachement(SenderName,SenderAdress,Recepient,Subject,Body);
               END;
          END;*/

    end;

    local procedure IanGetEmployeesWhoContractAreExpiringShortReminder(ManagerNo: Code[20]; IsLine: Boolean; IsOverView: Boolean): Text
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
        if IsOverView then
            Employee.SetRange("Grant Approver", ManagerNo);
        Employee.SetRange("Probation Status", Employee."Probation Status"::Confirmed);
        Employee.SetFilter("Employee Status", '%1|%2', Employee."Employee Status"::Active, Employee."Employee Status"::OnLeave);
        Employee.SetRange("Long Term", false);
        Employee.SetFilter("Employment Date", '<>%1', 0D);
        Employee.SetFilter("Type of Employee", '=%1|=%2', Employee."Type of Employee"::Contract
                                                       , Employee."Type of Employee"::"Expertriate-Payable");
        if Employee.FindFirst() then begin
            EmployeeCount := 0;
            repeat
                if IanCheckIfCOChasNotBeenInitiated(Employee."No.") then begin
                    Employee.CalcFields("Contract End Date");
                    if CalcDate(HrNotificationSetup."Contract Renewal Short", Today) = Employee."Contract End Date" then begin
                        EmployeeCount += 1;
                        TextToReturn += '<br>' + Format(EmployeeCount) + '. ' + Employee."Full Name";
                    end;
                end;
            until Employee.Next = 0;
        end;

        exit(TextToReturn);
    end;

    local procedure IanCheckIfCOChasNotBeenInitiated(EmpNo: Code[20]): Boolean
    var
        EmployeeChangeRequest: Record "Employee Change Request";
    begin
        EmployeeChangeRequest.Reset();
        EmployeeChangeRequest.SetRange("Employee No", EmpNo);
        EmployeeChangeRequest.SetRange("Nature of Change", EmployeeChangeRequest."Nature of Change"::"Contract Renewal");
        if EmployeeChangeRequest.FindFirst() then begin
            if not (EmployeeChangeRequest."Approval Status" in [EmployeeChangeRequest."Approval Status"::Approved,
                                                                EmployeeChangeRequest."Approval Status"::"Pending Approval",
                                                                EmployeeChangeRequest."Approval Status"::Rejected]) then
                exit(false)
            else
                exit(true);
        end else
            exit(true);
    end;

    local procedure IanCountEmployees(ManagerNo: Code[20]; IsLine: Boolean; IsOverView: Boolean): Integer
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
        if IsOverView then
            Employee.SetRange("Grant Approver", ManagerNo);
        Employee.SetRange("Probation Status", Employee."Probation Status"::Confirmed);
        Employee.SetFilter("Employee Status", '%1|%2', Employee."Employee Status"::Active, Employee."Employee Status"::OnLeave);
        Employee.SetRange("Long Term", true);
        Employee.SetFilter("Employment Date", '<>%1', 0D);
        Employee.SetFilter("Type of Employee", '=%1|=%2', Employee."Type of Employee"::Contract
                                                       , Employee."Type of Employee"::"Expertriate-Payable");
        if Employee.FindFirst() then begin
            EmployeeCount := 0;
            repeat
                if IanCheckIfCOChasNotBeenInitiated(Employee."No.") then begin
                    Employee.CalcFields("Contract End Date");
                    if CalcDate(HrNotificationSetup."COC Reminders", Today) = Employee."Contract End Date" then begin
                        EmployeeCount += 1;
                        TextToReturn += '<br>' + Format(EmployeeCount) + '. ' + Employee."Full Name";
                    end;
                end;
            until Employee.Next = 0;
        end;

        exit(EmployeeCount);
    end;

    local procedure "*********Activate Contracts*********"()
    begin
    end;

    local procedure IanRenewContract(var EmpChangeReq: Record "Employee Change Request")
    var
        NewEmployeeDonors: Record "New Employee Donors";
        EmployeeDonors: Record "Employee Donors";
        ContractChangeLine: Record "Contract Change Lines";
        EmployeeContractDetails: Record "Employee Contract Details";
        ContractConditions: Record "Contract Conditions";
        ContractChangeConditions: Record "Contract Change Conditions";
        ContractChangeLineCopy: Record "Contract Change Lines";
        EmploymentContract: Record "Employment Contract";
        Employee: Record Employee;
        PayrollSalaryCard: Record "Payroll Salary Card";
        SalaryScalePointers: Record "Salary Scale Pointers";
        EmployeePayrollScales: Record "Employee Payroll Scales";
        ContractExpiresToday: Boolean;
        ContractAlreadyExpired: Boolean;
    begin
        if not (EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"Contract Renewal"]) then
            exit;


        ContractChangeLine.Reset();
        ContractChangeLine.SetRange("Change No", EmpChangeReq."No.");
        ContractChangeLine.SetRange(Status, ContractChangeLine.Status::New);
        if ContractChangeLine.FindFirst() then begin
            if Employee.Get(ContractChangeLine."Employee No") then begin
                Employee."Notice Period" := ContractChangeLine."Notice Period";
                Employee.Validate(Grade, ContractChangeLine.Grade);
                if SalaryScalePointers.Get(ContractChangeLine.Grade, ContractChangeLine.Pointer) then
                    if PayrollSalaryCard.Get(EmpChangeReq."Employee No") then begin
                        PayrollSalaryCard."Basic Pay" := SalaryScalePointers."Basic Pay";
                        PayrollSalaryCard.Modify(true);
                    end;
                Employee.Validate("Job Title", ContractChangeLine."Job Code");
                Employee.Modify(true);
            end;
            if EmploymentContract.Get(ContractChangeLine."Contract Code") then begin
                if EmploymentContract."Contract Type" in [EmploymentContract."Contract Type"::"Long Term"] then begin
                    if Employee.Get(ContractChangeLine."Employee No") then begin
                        Employee."Long Term" := true;
                        Employee.Modify(true);
                    end;
                end;
                if EmploymentContract."Contract Type" in [EmploymentContract."Contract Type"::"Long Term"] then begin
                    Employee."Long Term" := true;
                    if EmploymentContract.Medical then begin
                        Employee."Covered Medically" := Employee."Covered Medically"::Yes;
                        if EmployeePayrollScales.Get(ContractChangeLine.Grade) then
                            Employee."Inpatient Ward Entitlement" := EmployeePayrollScales."Inpatient Ward Entitlement";
                    end;
                    Employee.Modify(true);
                end;
            end;
            ContractChangeLineCopy.Reset();
            ContractChangeLineCopy.SetRange("Change No", EmpChangeReq."No.");
            ContractChangeLineCopy.SetRange(Status, ContractChangeLineCopy.Status::Current);
            if ContractChangeLineCopy.FindFirst() then begin
                EmployeeContractDetails.Reset();
                EmployeeContractDetails.SetRange("Line No", ContractChangeLineCopy."Line No");
                EmployeeContractDetails.SetRange("Employee No", ContractChangeLineCopy."Employee No");
                EmployeeContractDetails.SetRange("Contract Code", ContractChangeLineCopy."Contract Code");
                if EmployeeContractDetails.FindFirst() then begin
                    EmployeeContractDetails."Contract Status" := EmployeeContractDetails."Contract Status"::Inactive;
                    EmployeeContractDetails.Modify(true);
                end;
            end;

            EmployeeContractDetails.Init;
            EmployeeContractDetails.TransferFields(ContractChangeLine);
            EmployeeContractDetails."Contract Status" := EmployeeContractDetails."Contract Status"::Active;
            if not EmployeeContractDetails.Get(ContractChangeLine."Employee No", ContractChangeLine."Line No") then
                EmployeeContractDetails.Insert;


            NewEmployeeDonors.Reset();
            NewEmployeeDonors.SetRange("Contract Code", ContractChangeLine."Contract Code");
            NewEmployeeDonors.SetRange("Employee No", ContractChangeLine."Employee No");
            NewEmployeeDonors.SetRange("Contract Line No", ContractChangeLine."Line No");
            if NewEmployeeDonors.FindSet then begin
                repeat
                    EmployeeDonors.Init;
                    EmployeeDonors.TransferFields(NewEmployeeDonors);
                    if not EmployeeDonors.Get(NewEmployeeDonors."Employee No", NewEmployeeDonors."Donor Code", NewEmployeeDonors."Contract Line No", NewEmployeeDonors."Contract Code") then
                        EmployeeDonors.Insert;
                until NewEmployeeDonors.Next = 0;
            end;

            ContractChangeConditions.Reset();
            ContractChangeConditions.SetRange("Contract Line No", ContractChangeLine."Line No");
            ContractChangeConditions.SetRange("Employee No", ContractChangeLine."Employee No");
            if ContractChangeConditions.FindSet then begin
                repeat
                    ContractConditions.Init;
                    ContractConditions.TransferFields(ContractChangeConditions);
                    ContractConditions.Insert;
                until ContractChangeConditions.Next = 0;
            end;

        end;
    end;

    local procedure IanCheckForExpiringContracts()
    var
        EmployeeContractDetails: Record "Employee Contract Details";
        CoCNo: Code[20];
        EmployeeChangeRequest: Record "Employee Change Request";
        Employee: Record Employee;
        EmployeeContractDetailsCopy: Record "Employee Contract Details";
        SalaryScalePointers: Record "Salary Scale Pointers";
        PayrollSalaryCard: Record "Payroll Salary Card";
    begin
        EmployeeContractDetails.Reset();
        EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
        EmployeeContractDetails.SetFilter("Contract End Date", '<=%1', Today);
        if EmployeeContractDetails.FindSet then begin
            CoCNo := '';
            repeat
                CoCNo := IanCheckForApprovedCoc(EmployeeContractDetails);
                if CoCNo <> '' then begin
                    if EmployeeChangeRequest.Get(CoCNo) then
                        IanRenewContract(EmployeeChangeRequest);
                end else begin
                    EmployeeContractDetails."Contract Status" := EmployeeContractDetails."Contract Status"::Inactive;
                    EmployeeContractDetails.Modify(true);
                end;
            until EmployeeContractDetails.Next = 0;
        end;
    end;

    local procedure IanCheckForApprovedCoc(EmployeeContractDetails: Record "Employee Contract Details"): Code[20]
    var
        EmployeeChangeRequest: Record "Employee Change Request";
        ContractChangeLines: Record "Contract Change Lines";
    begin
        EmployeeChangeRequest.Reset();
        EmployeeChangeRequest.SetRange("Employee No", EmployeeContractDetails."Employee No");
        EmployeeChangeRequest.SetRange("Approval Status", EmployeeChangeRequest."Approval Status"::Approved);
        EmployeeChangeRequest.SetRange("Nature of Change", EmployeeChangeRequest."Nature of Change"::"Contract Renewal");
        EmployeeChangeRequest.SetCurrentKey("No.");
        EmployeeChangeRequest.SetAscending("No.", true);
        if EmployeeChangeRequest.FindLast then begin
            ContractChangeLines.Reset();
            ContractChangeLines.SetRange("Change No", EmployeeChangeRequest."No.");
            ContractChangeLines.SetRange(Status, ContractChangeLines.Status::Current);
            ContractChangeLines.SetRange("Contract End Date", EmployeeContractDetails."Contract End Date");
            if ContractChangeLines.FindFirst() then
                exit(EmployeeChangeRequest."No.");
        end else
            exit('');
    end;

    local procedure IanCheckForContractsToActivate()
    var
        EmployeeContractDetails: Record "Employee Contract Details";
        CoCNo: Code[20];
        EmployeeChangeRequest: Record "Employee Change Request";
        Employee: Record Employee;
        EmployeeContractDetailsCopy: Record "Employee Contract Details";
        SalaryScalePointers: Record "Salary Scale Pointers";
        PayrollSalaryCard: Record "Payroll Salary Card";
    begin
        EmployeeContractDetails.Reset();
        EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Inactive);
        EmployeeContractDetails.SetFilter("Contract Start Date", '>=%1', Today);
        EmployeeContractDetails.SetFilter("Contract End Date", '>=%1', Today);
        if EmployeeContractDetails.FindSet then begin
            repeat
                EmployeeContractDetails."Contract Status" := EmployeeContractDetails."Contract Status"::Active;
                EmployeeContractDetails.Modify;
                if Employee.Get(EmployeeContractDetails."Employee No") then begin
                    if Employee.Status = Employee.Status::Inactive then begin
                        Employee.Status := Employee.Status::Active;
                        Employee.Modify;
                    end;
                    if EmployeeContractDetails."Job Title" <> '' then
                        Employee."Job Description" := EmployeeContractDetails."Job Title";
                    if EmployeeContractDetails.Grade <> '' then
                        Employee.Grade := EmployeeContractDetails.Grade;
                    if EmployeeContractDetails.Pointer <> '' then
                        Employee.Pointer := EmployeeContractDetails.Pointer;
                    if (EmployeeContractDetails.Pointer <> '') and (EmployeeContractDetails.Grade <> '') then begin
                        Employee."Payroll Grade" := EmployeeContractDetails.Grade + '.' + EmployeeContractDetails.Pointer;
                        Employee."Payroll Scale" := EmployeeContractDetails.Grade + '.' + EmployeeContractDetails.Pointer;
                        if SalaryScalePointers.Get(EmployeeContractDetails.Grade, EmployeeContractDetails.Pointer) then
                            if PayrollSalaryCard.Get(EmployeeContractDetails."Employee No") then begin
                                PayrollSalaryCard."Basic Pay" := SalaryScalePointers."Basic Pay";
                                PayrollSalaryCard.Modify(true);
                            end;
                    end;
                end;
            until EmployeeContractDetails.Next = 0;
        end;
    end;

    local procedure IanHasActiveContractOfSameDate(EmployeeContractDetails: Record "Employee Contract Details"): Boolean
    var
        EmployeeContractDetailsCopy: Record "Employee Contract Details";
    begin
        EmployeeContractDetailsCopy.Reset();
        EmployeeContractDetailsCopy.SetRange("Employee No", EmployeeContractDetails."Employee No");
        EmployeeContractDetailsCopy.SetRange("Contract Code", EmployeeContractDetails."Contract Code");
        EmployeeContractDetailsCopy.SetRange("Contract Start Date", EmployeeContractDetails."Contract Start Date");
        EmployeeContractDetailsCopy.SetRange("Contract End Date", EmployeeContractDetails."Contract End Date");
        EmployeeContractDetailsCopy.SetRange("Contract Status", EmployeeContractDetailsCopy."Contract Status"::Active);
        if EmployeeContractDetailsCopy.FindFirst() then
            exit(true)
        else
            exit(false);
    end;

    local procedure IanIsFutureContract(EmployeeContractDetails: Record "Employee Contract Details"): Boolean
    var
        EmployeeContractDetailsCopy: Record "Employee Contract Details";
    begin
        EmployeeContractDetailsCopy.Reset();
        EmployeeContractDetailsCopy.SetRange("Employee No", EmployeeContractDetails."Employee No");
        EmployeeContractDetailsCopy.SetRange("Contract Code", EmployeeContractDetails."Contract Code");
        EmployeeContractDetailsCopy.SetFilter("Contract Start Date", '<%1', EmployeeContractDetails."Contract Start Date");
        EmployeeContractDetailsCopy.SetRange("Contract Status", EmployeeContractDetailsCopy."Contract Status"::Active);
        if EmployeeContractDetailsCopy.FindFirst() then
            exit(true)
        else
            exit(false);
    end;

    local procedure IanDeactivateExitedEmployees()
    var
        EmployeeExit: Record "Employee Exit";
        Employee: Record Employee;
    begin
        EmployeeExit.Reset();
        EmployeeExit.SetRange(Status, EmployeeExit.Status::Approved);
        if EmployeeExit.FindSet then begin
            repeat
                if Employee.Get(EmployeeExit."Employee No") then begin
                    Employee.Status := Employee.Status::Inactive;
                    Employee.Modify;
                end;
            until EmployeeExit.Next = 0;
        end;
    end;
}

