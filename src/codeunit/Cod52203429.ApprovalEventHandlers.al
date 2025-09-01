codeunit 52203429 "Approval Event Handlers"
{

    trigger OnRun()
    begin
    end;

    var
        ContractPeriodTest: Text;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleaseEmployeeExit', '', false, false)]
    local procedure IanDeactivateEmployee(var EmployeeExit: Record "Employee Exit")
    var
        Employee: Record Employee;
    begin
        if Employee.Get(EmployeeExit."Employee No") then begin
            Employee."Date of Leaving" := EmployeeExit."Date of Exit";
            Employee."Inactive Date" := EmployeeExit."Date of Exit";
            Employee."Termination Date" := EmployeeExit."Date of Exit";
            Employee."Grounds for Term. Code" := EmployeeExit."Reason For Exit";
            Employee.Status := Employee.Status::Active;
            Employee."Cause of Inactivity Code" := EmployeeExit."Reason For Exit";
            if Employee.Modify then
                Message('Employee has been successfully');
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 1535, 'OnRejectApprovalRequest', '', false, false)]
    local procedure IanCheckForRejectionComments(var ApprovalEntry: Record "Approval Entry")
    var
        ApprovalCommentLine: Record "Approval Comment Line";
    begin
        // ApprovalCommentLine.Reset();
        // ApprovalCommentLine.SETRANGE("Document No.",ApprovalEntry."Document No.");
        // ApprovalCommentLine.SETRANGE("Record ID to Approve",ApprovalEntry."Record ID to Approve");
        // IF ApprovalCommentLine.ISEMPTY THEN
        //  ERROR('Atleast one rejection comment must be provided');
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleasTrainingApplication', '', false, false)]
    local procedure IanCountApprovedApplication(var TrainingApp: Record "Training Application")
    var
        TrainingPlanLines: Record "Training Plan Lines";
    begin
        TrainingPlanLines.Reset();
        TrainingPlanLines.SetRange("Calender Code", TrainingApp."Training Calender");
        TrainingPlanLines.SetRange("Training Need", TrainingApp."Training Need");
        if TrainingPlanLines.FindFirst() then begin
            TrainingPlanLines."No. of Applications" += 1;
            TrainingPlanLines.Modify(true);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleaseLeaveApplication', '', false, false)]
    local procedure IanIndicateEmployeeIsOnLeave(var LeaveApp: Record "leave Application")
    var
        Employee: Record Employee;
    begin
        if LeaveApp."Leave Code" = 'UPD' then begin
            if not (LeaveApp."Start Date" = Today) then
                exit;
            if Employee.Get(LeaveApp."Employee No") then begin
                Employee."Employee Status" := Employee."Employee Status"::OnLeave;
                Employee.Modify(true);
            end;
        end;
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", 'OnSendPayrollForApproval', '', false, false)]
    local procedure IanCreateApprovalEntriesForPayrollEmployees(var PayrollPeriod: Record "Payroll Periods")
    var
        PayrollApprovalLineEntries: Record "Payroll Approval Line Entries";
        Employee: Record Employee;
    begin
        PayrollApprovalLineEntries.Reset();
        PayrollApprovalLineEntries.DeleteAll;
        Employee.Reset();
        Employee.SetFilter("Employee status", '=%1|%2', Employee."Employee status"::Active, Employee."Employee status"::OnLeave);
        Employee.SetFilter("Type of Employee", '=%1', Employee."Type of Employee"::Contract);
        if Employee.FindSet then begin
            repeat
                PayrollApprovalLineEntries.Init;
                PayrollApprovalLineEntries."Payroll Period" := PayrollPeriod."Start Date";
                PayrollApprovalLineEntries."Employee No." := Employee."No.";
                PayrollApprovalLineEntries."Employee Name" := Employee.FullName();
                PayrollApprovalLineEntries.Insert;
            until Employee.Next = 0;
        end;
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleaseEmployeeDocumentUpload', '', false, false)]
    local procedure IanTransferApprovedDocumentsToEmployee(var AttachementUploadRequest: Record "Attachement Upload Request")
    var
        DocumentUploadLines: Record "Document Upload Lines";
        EmployeeAttachement: Record "Employee Attachements";
    begin
        DocumentUploadLines.Reset();
        DocumentUploadLines.SetRange(No, AttachementUploadRequest.No);
        DocumentUploadLines.SetFilter("File Path", '<>%1', '');
        if DocumentUploadLines.FindSet then begin
            repeat
                EmployeeAttachement.Init;
                EmployeeAttachement."Document No" := AttachementUploadRequest."Employee No";
                EmployeeAttachement."Employee Name" := AttachementUploadRequest."Employee Name";
                EmployeeAttachement.Name := DocumentUploadLines."Document Name";
                EmployeeAttachement."File path" := DocumentUploadLines."File Path";
                if EmployeeAttachement.Insert then
                    Message('Documents successfully uploaded');
            until DocumentUploadLines.Next = 0;
        end;

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleaseMedicalClaim', '', false, false)]
    local procedure IanSendEmailToEmployeeOnMedicalBalance(var MedicalCoverReceipt: Record "Medical Cover Receipt")
    var
        MedicalCoverTypes: Record "Medical Cover Types";
        SenderName: Text;
        SenderAddress: Text;
        Recipient: list of [Text];
        Body: Text;
        Subject: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        EmailType: Option;
        EmailEntries: Record "Email Entries";
    begin
        if MedicalCoverTypes.Get(MedicalCoverReceipt."Cover Type") then begin
            if MedicalCoverReceipt."Balance After" <= MedicalCoverTypes."Notify on Balance" then begin
                Recipient.Add(MedicalCoverReceipt."E-Mail Address");
                Subject := 'Medical Balance';
                Body := 'Dear ' + Format(MedicalCoverReceipt."Employee Name") + '<br> This is to inform you that your medical balance of type ' +
                      Format(MedicalCoverReceipt."Cover Type") + '<br> is below ' + Format(MedicalCoverTypes."Notify on Balance") +
                      '<br>This is a system generated E-mail, Kindly do not reply to it ' +
                      '<br> Kind Regards';
                IanSoftFactory.IanSendEmailWithoutAttachement(Recipient, Subject, Body);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleaseChangeRequest', '', false, false)]
    local procedure IanChangeEmployeeContract(var EmpChangeReq: Record "Employee Change Request")
    var
        EmployeeContractDetails: Record "Employee Contract Details";
        ContractChangeLines: Record "Contract Change Lines";
        ContractChangeConditions: Record "Contract Change Conditions";
        ContractConditions: Record "Contract Conditions";
        ContractLineNo: Integer;
    begin
        /*ContractChangeLines.Reset();
        ContractChangeLines.SETRANGE("Employee Name",EmpChangeReq."Employee No");
        ContractChangeLines.SETRANGE("Employee No",EmpChangeReq."No.");
        ContractChangeLines.SETRANGE(Salary,ContractChangeLines.Salary::"1");
        IF ContractChangeLines.FindFirst() then
          BEGIN
            IF EmployeeContractDetails.GET(ContractChangeLines."Employee Name",ContractChangeLines."Manager Name") THEN
                  BEGIN
                    EmployeeContractDetails."Contract Status":=EmployeeContractDetails."Contract Status"::Inactive;
                    EmployeeContractDetails.MODIFY;
                  END;
          END;
        
        ContractChangeLines.Reset();
        ContractChangeLines.SETRANGE("Employee Name",EmpChangeReq."Employee No");
        ContractChangeLines.SETRANGE("Employee No",EmpChangeReq."No.");
        ContractChangeLines.SETRANGE(Salary,ContractChangeLines.Salary::"0");
        IF ContractChangeLines.FindFirst() then
          BEGIN
        
            EmployeeContractDetails.INIT;
            EmployeeContractDetails."Employee No":=ContractChangeLines."Employee Name";
            EmployeeContractDetails."Contract Code":=ContractChangeLines."Contract Code";
            EmployeeContractDetails."Contract Description":=ContractChangeLines."Contract Description";
            EmployeeContractDetails."Contract Period":=ContractChangeLines."Contract Period";
            EmployeeContractDetails."Contract Start Date":=ContractChangeLines."Contract Start Date";
            EmployeeContractDetails."Contract End Date":=ContractChangeLines."Contract End Date";
            EmployeeContractDetails."Notice Period":=ContractChangeLines."Notice Period";
            EmployeeContractDetails."Contract Status":=EmployeeContractDetails."Contract Status"::Active;
            EmployeeContractDetails."Line No":=EmployeeContractDetails.COUNT+1;
            ContractLineNo:=EmployeeContractDetails."Line No";
            EmployeeContractDetails.INSERT;
        
            ContractConditions.Reset();
            ContractConditions.SETRANGE(Status,ContractConditions.Status::Active);
            ContractConditions.SETRANGE("Employee No",ContractChangeLines."Employee Name");
            IF ContractConditions.FINDSET THEN
              BEGIN
                REPEAT
                  ContractConditions.Status:=ContractConditions.Status::Inactive;
                  ContractConditions.MODIFY(TRUE);
                UNTIL ContractConditions.NEXT=0;
              END;
        
            ContractChangeConditions.Reset();
            ContractChangeConditions.SETRANGE("Employee No",ContractChangeLines."Employee Name");
            ContractChangeConditions.SETRANGE("Contract Line No",ContractChangeLines."Supervisor One");
            IF ContractChangeConditions.FINDSET THEN
              BEGIN
                REPEAT
                  ContractConditions.INIT;
                  ContractConditions."Employee No":=ContractChangeConditions."Employee No";
                  ContractConditions."Contract Line No":=ContractLineNo;
                  ContractConditions."Line No":=ContractConditions.COUNT+1;
                  ContractConditions.Condition:=ContractChangeConditions.Condition;
                  ContractConditions.Status:=ContractConditions.Status::Active;
                  ContractConditions.INSERT;
                UNTIL ContractChangeConditions.NEXT=0;
              END;
          END;
        */

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleaseChangeRequest', '', false, false)]
    local procedure IanNotifyEmployeeOnContractChange(var EmpChangeReq: Record "Employee Change Request")
    var
        EmployeeContractDetails: Record "Employee Contract Details";
        ContractChangeLines: Record "Contract Change Lines";
        ContractChangeConditions: Record "Contract Change Conditions";
        ContractConditions: Record "Contract Conditions";
        ContractLineNo: Integer;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAddress: Text;
        Recipient: list of [Text];
        Mail: Codeunit Mail;
        MailCC: list of [Text];
        Subject: Text;
        Body: Text;
        ContractPeriod: Text;
        UserSetup: Record "User Setup";
        EmployeeCopy: Record Employee;
        HRDates: Codeunit "HR Dates";
    begin
        if not (EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"Contract Renewal"]) then
            exit;

        ContractChangeLines.Reset();
        ContractChangeLines.SetRange("Change No", EmpChangeReq."No.");
        ContractChangeLines.SetRange(Status, ContractChangeLines.Status::New);
        ContractChangeLines.SetFilter("Contract Code", '<>%1', '');
        if ContractChangeLines.FindFirst() then begin
            if Employee.Get(EmpChangeReq."Employee No") then begin
                Recipient.Add(Employee."Company E-Mail");
                Subject := 'Contract Renewal';
                Body := 'Hello ' + Format(Employee."Full Name") +
                      '<br> Congratulations! Your contract has been renewed for another ' + Format(HRDates.DetermineAge(ContractChangeLines."Contract Start Date",
                        ContractChangeLines."Contract End Date")) +
                      ' effective ' + IanSoftFactory.FormatDateWithOrdinal(ContractChangeLines."Contract Start Date") +
                      'on grant(s): <br>' + GetContractLineGrants(ContractChangeLines) + '<br> You will be notified when the contract is ready for your sign off.' +
                      '<br><br> Have a productive day ahead! ' +
                      '<br>Regards' +
                      '<br>HR Department';
                UserSetup.Reset();
                UserSetup.SetRange("Notify on Contract Renewal", true);
                if UserSetup.FindSet then begin
                    repeat
                        if EmployeeCopy.Get(UserSetup."Employee No.") then
                            Recipient.Add(EmployeeCopy."Company E-Mail");
                    until UserSetup.Next = 0;
                end;
                IanSoftFactory.IanSendEmailWithoutAttachement(Recipient, Subject, Body);
            end;
        end;
    end;


    Procedure GetContractLineGrants(var ContractChangeLines: Record "Contract Change Lines"): Text
    var
        NewEmployeeDonors: Record "New Employee Donors";
        Grants: Text;
    begin
        Grants := '';
        NewEmployeeDonors.Reset();
        NewEmployeeDonors.SetRange("Contract Line No", ContractChangeLines."Line No");
        NewEmployeeDonors.SetRange("Employee No", ContractChangeLines."Employee No");
        NewEmployeeDonors.SetRange("Change No", ContractChangeLines."Change No");
        if NewEmployeeDonors.FindSet() then begin
            Grants := '<table>';
            Grants += '<tr>';
            Grants += '<th><b>Donor Code</b></th>';
            Grants += '<th><b>Donor Name</b></th>';
            Grants += '<th><b>Percentage</b></th>';
            Grants += '</tr>';
            repeat
                Grants += '<tr>';
                Grants += '<td>' + NewEmployeeDonors."Donor Code" + '</td>';
                Grants += '<td>' + NewEmployeeDonors."Donor Name" + '</td>';
                Grants += '<td>' + Format(NewEmployeeDonors.Percentage) + '</td>';
                Grants += '</tr>';
            until NewEmployeeDonors.Next() = 0;
            Grants += '</table>';
        end;
        exit(Grants);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleaseEmployee', '', false, false)]
    local procedure IanRenameEmployeeOnApproval(var Employee: Record Employee)
    var
        EmployeeBeneficiaries: Record "Employee Beneficiaries";
        EmployeeProffesionalBodies: Record "Employee Proffesional Bodies";
        EmployeeEmergencyContacts: Record "Employee Emergency Contacts";
        EmployeeRelative: Record "Employee Relative";
        EmployeeDepandants: Record "Employee Depandants";
        HumanResourcesSetup: Record "Human Resources Setup";
        EmployeeContractDetails: Record "Employee Contract Details";
        EmployeeDonors: Record "Employee Donors";
        AlternativeAddress: Record "Alternative Address";
        EmployeeQualification: Record "Employee Qualification";
        EmployeeWorkHistory: Record "Employee Work History";
        NextEmployeeNo: Code[20];
        NoSeriesManagement: Codeunit "No. Series";
    begin
        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("Employee Nos.");
        if Employee."Type of Employee" in [Employee."Type of Employee"::Contract] then
            NextEmployeeNo := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Employee Nos.", 0D, true);
        if Employee."Type of Employee" in [Employee."Type of Employee"::Seconded] then
            NextEmployeeNo := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Seconded Nos.", 0D, true);

        if NextEmployeeNo <> '' then begin
            EmployeeBeneficiaries.Reset();
            EmployeeBeneficiaries.SetRange("Employee No.", Employee."No.");
            if EmployeeBeneficiaries.FindSet then begin
                repeat
                    EmployeeBeneficiaries.Rename(EmployeeBeneficiaries."No.", NextEmployeeNo);
                until EmployeeBeneficiaries.Next = 0;
            end;

            EmployeeContractDetails.Reset();
            EmployeeContractDetails.SetRange("Employee No", Employee."No.");
            if EmployeeContractDetails.FindSet then begin
                repeat
                    EmployeeContractDetails.Rename(NextEmployeeNo, EmployeeContractDetails."Line No");
                    EmployeeDonors.Reset();
                    EmployeeDonors.SetRange("Employee No", Employee."No.");
                    if EmployeeDonors.FindSet then begin
                        repeat
                            EmployeeDonors.Rename(NextEmployeeNo, EmployeeDonors."Donor Code", EmployeeContractDetails."Line No", EmployeeContractDetails."Contract Code");
                        until EmployeeDonors.Next = 0;
                    end;
                until EmployeeContractDetails.Next = 0;
            end;

            EmployeeDepandants.Reset();
            EmployeeDepandants.SetRange("Employee No.", Employee."No.");
            if EmployeeDepandants.FindSet then begin
                repeat
                    EmployeeDepandants.Rename(EmployeeDepandants."Line No.", NextEmployeeNo);
                until EmployeeDepandants.Next = 0;
            end;

            EmployeeEmergencyContacts.Reset();
            EmployeeEmergencyContacts.SetRange("Employee No.", Employee."No.");
            if EmployeeEmergencyContacts.FindSet then begin
                repeat
                    EmployeeEmergencyContacts.Rename(EmployeeEmergencyContacts."Line No", NextEmployeeNo);
                until EmployeeEmergencyContacts.Next = 0;
            end;

            EmployeeProffesionalBodies.Reset();
            EmployeeProffesionalBodies.SetRange("Employee No.", Employee."No.");
            if EmployeeProffesionalBodies.FindSet then begin
                repeat
                    EmployeeProffesionalBodies.Rename(NextEmployeeNo, EmployeeProffesionalBodies."Line No.");
                until EmployeeProffesionalBodies.Next = 0;
            end;

            EmployeeQualification.Reset();
            EmployeeQualification.SetRange("Employee No.", Employee."No.");
            if EmployeeQualification.FindSet then begin
                repeat
                    EmployeeQualification.Rename(NextEmployeeNo, EmployeeQualification."Line No.");
                until EmployeeQualification.Next = 0;
            end;

            EmployeeRelative.Reset();
            EmployeeRelative.SetRange("Employee No.", Employee."No.");
            if EmployeeRelative.FindSet then begin
                repeat
                    EmployeeRelative.Rename(NextEmployeeNo, EmployeeRelative."Line No.");
                until EmployeeRelative.Next = 0;
            end;

            EmployeeWorkHistory.Reset();
            EmployeeWorkHistory.SetRange("Employee No.", Employee."No.");
            if EmployeeWorkHistory.FindSet then begin
                repeat
                    EmployeeWorkHistory.Rename(NextEmployeeNo, EmployeeWorkHistory."Line No.");
                until EmployeeWorkHistory.Next = 0;
            end;

            Employee.Rename(NextEmployeeNo);
            //Employee.RENAME();
        end;

        //IanOnAfterRenameEmployee(NextEmployeeNo);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterRejectRenewal', '', false, false)]
    local procedure IanNotifyEmployeeOnContractRenewalRejection(var EmployeeChangeRequest: Record "Employee Change Request")
    var
        EmployeeContractDetails: Record "Employee Contract Details";
        ContractChangeLines: Record "Contract Change Lines";
        ContractChangeConditions: Record "Contract Change Conditions";
        ContractConditions: Record "Contract Conditions";
        ContractLineNo: Integer;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAddress: Text;
        Recipient: list of [Text];
        Subject: Text;
        Body: Text;
        ContractPeriod: Text;
        UserSetup: Record "User Setup";
    begin
        if not (EmployeeChangeRequest."Nature of Change" in [EmployeeChangeRequest."Nature of Change"::"Contract Renewal"]) then
            exit;

        ContractChangeLines.Reset();
        ContractChangeLines.SetRange("Change No", EmployeeChangeRequest."No.");
        ContractChangeLines.SetRange(Status, ContractChangeLines.Status::New);
        if ContractChangeLines.FindFirst() then begin
            UserSetup.Reset();
            UserSetup.SetRange("Notify on Contract Renewal", true);
            if UserSetup.FindSet then begin
                repeat
                    if Employee.Get(UserSetup."Employee No.") then begin
                        Recipient.Add(Employee."Company E-Mail");
                        Subject := 'Contract Renewal';
                        Body := 'Hello ' + Format(Employee."First Name") +
                              '<br> We are sorry to inform you that your contract renewal for Employee ' + Format(EmployeeChangeRequest."Employee Name") +
                              ' for the period ' + Format(ContractChangeLines."Contract Period") + ' has been rejected ' +
                              '<br> Kindly log in to the HRMIS and initiate staff exit' +
                              '<br> This is a system generated email, do not reply to it' +
                              '<br>Regards';
                        IanSoftFactory.IanSendEmailWithoutAttachement(Recipient, Subject, Body);
                    end;
                until UserSetup.Next = 0;
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleaseChangeRequest', '', false, false)]
    local procedure IanNotifyEmployeeOnContractChangeCondition(var EmpChangeReq: Record "Employee Change Request")
    var
        EmployeeContractDetails: Record "Employee Contract Details";
        ContractChangeLines: Record "Contract Change Lines";
        ContractChangeConditions: Record "Contract Change Conditions";
        ContractConditions: Record "Contract Conditions";
        ContractLineNo: Integer;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAddress: Text;
        Recipient: list of [Text];
        Subject: Text;
        Body: Text;
        ContractPeriod: Text;
        UserSetup: Record "User Setup";
        EmployeeCopy: Record Employee;
    begin
        if not (EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"Contract Change Condition"]) then
            exit;

        ContractChangeLines.Reset();
        ContractChangeLines.SetRange("Change No", EmpChangeReq."No.");
        ContractChangeLines.SetRange(Status, ContractChangeLines.Status::New);
        if ContractChangeLines.FindFirst() then begin
            if Employee.Get(EmpChangeReq."Employee No") then begin
                Recipient.Add(Employee."Company E-Mail");
                Subject := 'Contract Upgrade';
                Body := 'Dear ' + Format(Employee."First Name") +
                      '<br><br> Congratulations! Further to your recommendations by the management,' +
                      'you have been upgraded to ' + Format(ContractChangeLines."Job Title") + '- Job grade ' +
                      Format(ContractChangeLines.Grade + '.' + ContractChangeLines.Pointer) + '.' +
                      '<br><br> The HR team will notify you when the contract is ready for your sign off' +
                      '<br><br> Have a productive day ahead! ' +
                      '<br>HR Department';

                UserSetup.Reset();
                UserSetup.SetRange("Notify on Contract Renewal", true);
                if UserSetup.FindSet then begin
                    repeat
                        if EmployeeCopy.Get(UserSetup."Employee No.") then
                            Recipient.Add(EmployeeCopy."Company E-Mail");
                    until UserSetup.Next = 0;
                end;
                IanSoftFactory.IanSendEmailWithoutAttachement(Recipient, Subject, Body);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleaseEmployee', '', false, false)]
    local procedure IanNotifyCreatorOnEmployeeApproval(var Employee: Record Employee)
    var
        EmployeeContractDetails: Record "Employee Contract Details";
        ContractChangeLines: Record "Contract Change Lines";
        ContractChangeConditions: Record "Contract Change Conditions";
        ContractConditions: Record "Contract Conditions";
        ContractLineNo: Integer;
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAddress: Text;
        Recipient: list of [Text];
        Subject: Text;
        Body: Text;
        ContractPeriod: Text;
        UserSetup: Record "User Setup";
        EmployeeCopy: Record Employee;
    begin
        if UserSetup.Get(Employee."Created By") then begin
            EmployeeCopy.Get(UserSetup."Employee No.");
            Recipient.Add(EmployeeCopy."Company E-Mail");
            Subject := 'Employee pproval';
            Body := 'Dear ' + Format(EmployeeCopy."First Name") +
                  '<br><br> The employee by name ,' + Format(Employee."Full Name") +
                  'has been approved ' +
                  '<br><br> Have a productive day ahead! ' +
                  '<br>HR Department';
            IanSoftFactory.IanSendEmailWithoutAttachement(Recipient, Subject, Body);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleaseJobRequsition', '', false, false)]
    local procedure IanNotifyEmpRequesterOnApproval(var JobRequisition: Record "Job Requisition")
    var
        EmployeeContractDetails: Record "Employee Contract Details";
        ContractChangeLines: Record "Contract Change Lines";
        ContractChangeConditions: Record "Contract Change Conditions";
        ContractConditions: Record "Contract Conditions";
        ContractLineNo: Integer;
        Employee: Record Employee;
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAddress: Text;
        Recipient: list of [Text];
        Subject: Text;
        Body: Text;
        ContractPeriod: Text;
        UserSetup: Record "User Setup";
    begin
        if Employee.Get(JobRequisition."Employee No") then begin
            Recipient.Add(Employee."Company E-Mail");
            Subject := 'Employee Requisition Approval';
            Body := 'Dear ' + Format(Employee."First Name") +
                  '<br> This is to inform you that the employee requisition for position ' + Format(JobRequisition."Job Description") +
                  ' has been approved <br>' +
                  '<br> This is a system generated email, do not reply to it' +
                  '<br>Regards';
            UserSetup.Reset();
            UserSetup.SetRange("Job Req Notification", true);
            if UserSetup.FindSet then begin
                repeat
                    Recipient.Add(UserSetup."E-Mail");
                until UserSetup.Next = 0;
                IanSoftFactory.IanSendEmailWithoutAttachement(Recipient, Subject, Body);
            end;
        end;
    end;

    //[EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt.", 'OnApproveApprovalRequest', '', false, false)]
    local procedure IanNotifyRewardOnPayrollApproval(var ApprovalEntry: Record "Approval Entry")
    var
        Employee: Record Employee;
        UserSetup: Record "User Setup";
        SenderName: Text;
        SenderAddress: Text;
        Recipient: list of [Text];
        Subject: Text;
        Body: Text;
    begin
        if not (ApprovalEntry."Document Type" in [ApprovalEntry."Document Type"::Payroll]) then
            exit;


        UserSetup.Reset();
        UserSetup.SetRange("Payroll Notification", true);
        if UserSetup.FindSet then begin
            repeat
                Recipient.Add(UserSetup."E-Mail");
                Subject := 'Payroll Approval';
                if Employee.Get(ApprovalEntry."Approver No") then begin

                end;
            until UserSetup.Next = 0;
        end;
    end;

    local procedure IanOnAfterRenameEmployee(EmployeeNo: Code[20])
    var
        NoSeriesManagement: Codeunit "No. Series";
        Employee: Record Employee;
        EmployeeInductionHeader: Record "Employee Induction Header";
        InductionNo: Code[20];
        HumanResourcesSetup: Record "Human Resources Setup";
    begin
        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("Employee Induction Nos.");
        InductionNo := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Employee Induction Nos.", Today, true);
        EmployeeInductionHeader.Init;
        EmployeeInductionHeader.No := InductionNo;
        EmployeeInductionHeader.Insert(true);

        EmployeeInductionHeader.Get(InductionNo);
        EmployeeInductionHeader.Validate("Employee No", EmployeeNo);
        EmployeeInductionHeader.Modify(true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleasePayroll', '', false, false)]
    local procedure IansendEmailOnPayrollApproval(var PayrollPeriods: Record "Payroll Periods")
    var
        SenderName: Text;
        SenderAddress: Text;
        Recipients: list of [Text];
        Subject: Text;
        Body: Text;
        ReceiverName: Text;
        UserSetup: array[2] of Record "User Setup";
        Employee: array[2] of Record Employee;
        ApprovalEntry: Record "Approval Entry";
        IansoftFactory: Codeunit IanSoftFactory;
    begin
        UserSetup[1].Reset();
        UserSetup[1].SetRange("Contract Management", true);
        if UserSetup[1].FindSet then begin
            repeat
                Recipients.Add(UserSetup[1]."E-Mail");
                Subject := 'Payroll Approval';
                Employee[1].Get(UserSetup[1]."Employee No.");
                UserSetup[2].Get(UserId);
                Employee[2].Get(UserSetup[2]."Employee No.");
                Body := 'Dear ' + Employee[1]."First Name" +
                       '<br><br>' + Employee[2]."First Name" + ' has approved payroll' +
                       '<br><br>Kind regards';
                IansoftFactory.IanSendEmailWithoutAttachement(Recipients, Subject, Body);
            until UserSetup[1].Next = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", IanOnAfterReleaseLeaveRecall, '', false, false)]
    local procedure UpdateLeaveApplicationRecallStatus(LeaveRecall: Record "leave Recall")
    var
        LeaveApplication: Record "leave Application";
        HRNotificationHandler: Codeunit "HR Notification Handler";
        Employee: Record Employee;
        HODName: Text;
        HODEmail: Text;
        RelieverName: Text;
        RelieverEmail: Text;
        ApplicantName: Text;
        ApplicantEmail: Text;
    begin
        if LeaveApplication.Get(LeaveRecall."Leave No.To Recall") then begin
            LeaveApplication."Recall Status" := LeaveApplication."Recall Status"::"Recalled";
            if Employee.Get(LeaveRecall."Supervisor Code") then begin
                HODName := Employee.FullName();
                HODEmail := Employee."Company E-Mail";
            end;
            if Employee.Get(LeaveRecall.Reliever) then begin
                RelieverName := Employee.FullName();
                RelieverEmail := Employee."Company E-Mail";
            end;
            if Employee.Get(LeaveRecall."Employee No") then begin
                ApplicantName := Employee.FullName();
                ApplicantEmail := Employee."Company E-Mail";
            end;
            if LeaveApplication.Modify() then begin
                HRNotificationHandler.SendLeaveRecallApprovedNotification(LeaveRecall."Leave No.To Recall", LeaveRecall."Employee Name", LeaveApplication."Leave Type Decription", LeaveApplication."Days Applied", LeaveRecall."Days To Recall",
                                        HODName, HODEmail, RelieverName, RelieverEmail, LeaveRecall."Start Date", LeaveRecall."End Date", LeaveRecall."Reporting Date", ApplicantEmail, 'https://hrcentral.integrity.go.ke/');
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Approvals Mgmt. Ext", OnCancelLeaveAppApprovalRequest, '', false, false)]
    local procedure SendEmailToRelieverOnCancelLeaveApplication(LeaveApp: Record "leave Application")
    var
        HrNotificationHandler: Codeunit "HR Notification Handler";
        Employee: Record Employee;
        RelieverEmail: Text;
    begin
        if Employee.Get(LeaveApp.Reliever) then begin
            Employee.TestField("Company E-Mail");
            RelieverEmail := Employee."Company E-Mail";
        end;
        HrNotificationHandler.SendLeaveApplicationCancelledNotification(LeaveApp."Application No", LeaveApp."Employee Name", LeaveApp."Leave Type Decription", LeaveApp."Reliever Name", RelieverEmail, 'https://hrcentral.integrity.go.ke/');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", IanOnAfterReleaseEmployeeExit, '', false, false)]
    local procedure SendNotificationOnEmployeeExitApproval(EmployeeExit: Record "Employee Exit")
    var
        HRNotificationHandler: Codeunit "HR Notification Handler";
    begin

    end;
}

