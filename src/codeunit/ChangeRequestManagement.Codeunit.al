codeunit 52203433 "Change Request Management"
{

    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleaseChangeRequest', '', false, false)]
    local procedure IanEffectChangesOfApprovedRequest(var EmpChangeReq: Record "Employee Change Request")
    begin
        if EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::Beneficiaries] then
            IanChangeBeneficiaries(EmpChangeReq);

        if EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"Emergency Contacts"] then
            IanChangeEmergencyContacts(EmpChangeReq);

        if EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"Medical Dependants"] then
            IanChangeMedicalDependants(EmpChangeReq);

        if EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"Next Of Kin"] then
            IanChangeNextOfKin(EmpChangeReq);

        if EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"Proffesional Bodies"] then
            IanChangeProffesionalBodies(EmpChangeReq);

        if EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::Qualifications] then
            IanChangeQualification(EmpChangeReq);

        if EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"Work History"] then
            IanChangeWorkHistory(EmpChangeReq);

        if EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"Bio Data"] then
            IanChangeEmployeeBioData(EmpChangeReq);

        if EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"Asset Assignment"] then
            IanChangeAssignAssets(EmpChangeReq);
        if EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"Employment Terms"] then
            IanChangeEmploymentTerms(EmpChangeReq);
        if EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"Transfer"] then
            IanEffectTransfer(EmpChangeReq);
    end;
    local procedure IanChangeEmploymentTerms(EmployeeChangeRequest: Record "Employee Change Request")
    var
        Emp: Record Employee;
    begin
        Emp.Get(EmployeeChangeRequest."Employee No");
        Emp.Validate(Grade,EmployeeChangeRequest."New Grade");
        Emp.Validate(Pointer,EmployeeChangeRequest."New Step");
        Emp.Modify();
    end;
    local procedure IanEffectTransfer(EmployeeChangeRequest: Record "Employee Change Request")
    var
        Emp: Record Employee;
    begin
        Emp.Get(EmployeeChangeRequest."Employee No");
        Emp.Validate("Global Dimension 2 Code", EmployeeChangeRequest."New Department");
        Emp.Modify();
    end;

    local procedure IanChangeQualification(EmployeeChangeRequest: Record "Employee Change Request")
    var
        EmployeeQualificationChange: Record "Employee Qualification Change";
        EmployeeQualification: Record "Employee Qualification";
    begin
        EmployeeQualificationChange.Reset();
        EmployeeQualificationChange.SetRange("Change No", EmployeeChangeRequest."No.");
        EmployeeQualificationChange.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
        if EmployeeQualificationChange.FindSet then begin
            repeat
                if EmployeeQualificationChange.Action in [EmployeeQualificationChange.Action::"New Addition"] then begin
                    EmployeeQualification.Init;
                    EmployeeQualification.TransferFields(EmployeeQualificationChange);
                    EmployeeQualification.Insert;
                end;
            until EmployeeQualificationChange.Next = 0;
        end;
    end;

    local procedure IanChangeWorkHistory(EmployeeChangeRequest: Record "Employee Change Request")
    var
        EmployeeWorkHistory: Record "Employee Work History";
        EmployeeWorkHistoryCH: Record "Employee Work History CH";
    begin
        EmployeeWorkHistoryCH.Reset();
        EmployeeWorkHistoryCH.SetRange("Change No", EmployeeChangeRequest."No.");
        EmployeeWorkHistoryCH.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
        if EmployeeWorkHistoryCH.FindSet then begin
            repeat
                if EmployeeWorkHistoryCH.Action in [EmployeeWorkHistoryCH.Action::"New Addition"] then begin
                    EmployeeWorkHistory.Init;
                    EmployeeWorkHistory.TransferFields(EmployeeWorkHistoryCH);
                    EmployeeWorkHistory.Insert;
                end;
            until EmployeeWorkHistoryCH.Next = 0;
        end;
    end;

    local procedure IanChangeMedicalDependants(EmployeeChangeRequest: Record "Employee Change Request")
    var
        EmployeeDepandants: Record "Employee Depandants";
        EmployeeDepandantsChange: Record "Employee Depandants Change";
    begin
        EmployeeDepandantsChange.Reset();
        EmployeeDepandantsChange.SetRange("Change No", EmployeeChangeRequest."No.");
        EmployeeDepandantsChange.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
        if EmployeeDepandantsChange.FindSet then begin
            repeat
                if EmployeeDepandantsChange.Action in [EmployeeDepandantsChange.Action::"New Addition"] then begin
                    EmployeeDepandants.Init;
                    EmployeeDepandants.TransferFields(EmployeeDepandantsChange);
                    EmployeeDepandants.Insert;
                end;

                if EmployeeDepandantsChange.Action in [EmployeeDepandantsChange.Action::Remove] then begin
                    EmployeeDepandants.Reset();
                    EmployeeDepandants.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
                    EmployeeDepandants.SetRange("Line No.", EmployeeDepandantsChange."Line No.");
                    if EmployeeDepandants.FindFirst() then
                        EmployeeDepandants.Delete;
                end;

            until EmployeeDepandantsChange.Next = 0;
        end;
    end;

    local procedure IanChangeBeneficiaries(EmployeeChangeRequest: Record "Employee Change Request")
    var
        EmployeeBeneficiaries: Record "Employee Beneficiaries";
        EmployeeBeneficiariesChange: Record "Employee Beneficiaries Change";
    begin
        EmployeeBeneficiariesChange.Reset();
        EmployeeBeneficiariesChange.SetRange("Change No", EmployeeChangeRequest."No.");
        EmployeeBeneficiariesChange.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
        if EmployeeBeneficiariesChange.FindSet then begin
            repeat
                if EmployeeBeneficiariesChange.Action in [EmployeeBeneficiariesChange.Action::"New Addition"] then begin
                    EmployeeBeneficiaries.Init;
                    EmployeeBeneficiaries.TransferFields(EmployeeBeneficiariesChange);
                    EmployeeBeneficiaries.Percentage := EmployeeBeneficiariesChange."New Allocation";
                    EmployeeBeneficiaries.Insert;
                end;

                if EmployeeBeneficiariesChange.Action in [EmployeeBeneficiariesChange.Action::Remove] then begin
                    EmployeeBeneficiaries.Reset();
                    EmployeeBeneficiaries.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
                    EmployeeBeneficiaries.SetRange("No.", EmployeeBeneficiariesChange."No.");
                    if EmployeeBeneficiaries.FindFirst() then
                        EmployeeBeneficiaries.Delete;
                end;

                if EmployeeBeneficiariesChange.Action in [EmployeeBeneficiariesChange.Action::"Modify Allocation"] then begin
                    EmployeeBeneficiaries.Reset();
                    EmployeeBeneficiaries.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
                    EmployeeBeneficiaries.SetRange("No.", EmployeeBeneficiariesChange."No.");
                    if EmployeeBeneficiaries.FindFirst() then begin
                        EmployeeBeneficiaries.Percentage := EmployeeBeneficiariesChange."New Allocation";
                        EmployeeBeneficiaries.Modify(true);
                    end;
                end;

            until EmployeeBeneficiariesChange.Next = 0;
        end;
    end;

    local procedure IanChangeEmergencyContacts(EmployeeChangeRequest: Record "Employee Change Request")
    var
        EmployeeEmergencyContacts: Record "Employee Emergency Contacts";
        EmployeeEmergencyContactsC: Record "Employee Emergency Contacts C";
    begin
        EmployeeEmergencyContactsC.Reset();
        EmployeeEmergencyContactsC.SetRange("Change No", EmployeeChangeRequest."No.");
        EmployeeEmergencyContactsC.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
        if EmployeeEmergencyContactsC.FindSet then begin
            repeat
                if EmployeeEmergencyContactsC.Action in [EmployeeEmergencyContactsC.Action::"New Addition"] then begin
                    EmployeeEmergencyContacts.Init;
                    EmployeeEmergencyContacts.TransferFields(EmployeeEmergencyContactsC);
                    EmployeeEmergencyContacts.Insert;
                end;

                if EmployeeEmergencyContactsC.Action in [EmployeeEmergencyContactsC.Action::Remove] then begin
                    EmployeeEmergencyContacts.Reset();
                    EmployeeEmergencyContacts.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
                    EmployeeEmergencyContacts.SetRange("Line No", EmployeeEmergencyContactsC."Line No");
                    if EmployeeEmergencyContacts.FindFirst() then
                        EmployeeEmergencyContacts.Delete;
                end;

            until EmployeeEmergencyContactsC.Next = 0;
        end;
    end;

    local procedure IanChangeAssignAssets(EmployeeChangeRequest: Record "Employee Change Request")
    var
        MiscArticleInformation: Record "Misc. Article Information";
        MiscArticleInformationCH: Record "Misc. Article Information CH";
    begin
        MiscArticleInformationCH.Reset();
        MiscArticleInformationCH.SetRange("Change No", EmployeeChangeRequest."No.");
        MiscArticleInformationCH.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
        if MiscArticleInformationCH.FindSet then begin
            repeat
                if MiscArticleInformationCH.Action in [MiscArticleInformationCH.Action::"New Addition"] then begin
                    MiscArticleInformation.Init;
                    MiscArticleInformation.TransferFields(MiscArticleInformationCH);
                    MiscArticleInformation.Insert;
                end;

                if MiscArticleInformationCH.Action in [MiscArticleInformationCH.Action::Return] then begin
                    MiscArticleInformation.Reset();
                    MiscArticleInformation.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
                    MiscArticleInformation.SetRange("Line No.", MiscArticleInformationCH."Line No.");
                    if MiscArticleInformation.FindFirst() then
                        MiscArticleInformation.Delete;
                end;

            until MiscArticleInformationCH.Next = 0;
        end;
    end;

    local procedure IanChangeNextOfKin(EmployeeChangeRequest: Record "Employee Change Request")
    var
        EmployeeRelative: Record "Employee Relative";
        EmployeeRelativeChange: Record "Employee Relative Change";
    begin
        EmployeeRelativeChange.Reset();
        EmployeeRelativeChange.SetRange("Change No", EmployeeChangeRequest."No.");
        EmployeeRelativeChange.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
        if EmployeeRelativeChange.FindSet then begin
            repeat
                if EmployeeRelativeChange.Action in [EmployeeRelativeChange.Action::"New Addition"] then begin
                    EmployeeRelative.Init;
                    EmployeeRelative.TransferFields(EmployeeRelativeChange);
                    EmployeeRelative.Insert;
                end;

                if EmployeeRelativeChange.Action in [EmployeeRelativeChange.Action::Remove] then begin
                    EmployeeRelative.Reset();
                    EmployeeRelative.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
                    EmployeeRelative.SetRange("Line No.", EmployeeRelativeChange."Line No.");
                    if EmployeeRelative.FindFirst() then
                        EmployeeRelative.Delete;
                end;
            until EmployeeRelativeChange.Next = 0;
        end;
    end;

    local procedure IanChangeProffesionalBodies(EmployeeChangeRequest: Record "Employee Change Request")
    var
        EmployeeProffesionalBodies: Record "Employee Proffesional Bodies";
        EmployeeProffesionalBodiesC: Record "Employee Proffesional Bodies C";
    begin
        EmployeeProffesionalBodiesC.Reset();
        EmployeeProffesionalBodiesC.SetRange("Change No", EmployeeChangeRequest."No.");
        EmployeeProffesionalBodiesC.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
        if EmployeeProffesionalBodiesC.FindSet then begin
            repeat
                if EmployeeProffesionalBodiesC.Action in [EmployeeProffesionalBodiesC.Action::"New Addition"] then begin
                    EmployeeProffesionalBodies.Init;
                    EmployeeProffesionalBodies.TransferFields(EmployeeProffesionalBodiesC);
                    EmployeeProffesionalBodies.Insert;
                end;

                if EmployeeProffesionalBodiesC.Action in [EmployeeProffesionalBodiesC.Action::Remove] then begin
                    EmployeeProffesionalBodies.Reset();
                    EmployeeProffesionalBodies.SetRange("Employee No.", EmployeeChangeRequest."Employee No");
                    EmployeeProffesionalBodies.SetRange("Line No.", EmployeeProffesionalBodiesC."Line No.");
                    if EmployeeProffesionalBodies.FindFirst() then
                        EmployeeProffesionalBodies.Delete;
                end;
            until EmployeeProffesionalBodiesC.Next = 0;
        end;
    end;

    local procedure IanChangeEmployeeBioData(EmployeeChangeRequest: Record "Employee Change Request")
    var
        EmployeeBioDataChange: Record "Employee Bio Data Change";
        Employee: Record Employee;
    begin
        EmployeeBioDataChange.Reset();
        EmployeeBioDataChange.SetRange("Change No.", EmployeeChangeRequest."No.");
        EmployeeBioDataChange.SetRange(Status, EmployeeBioDataChange.Status::New);
        if EmployeeBioDataChange.FindFirst() then begin
            Employee.Get(EmployeeBioDataChange."Employee No.");
            if EmployeeBioDataChange."Passport No" <> '' then
                Employee."Passport Number" := EmployeeBioDataChange."Passport No";
            if EmployeeBioDataChange."Phone Number" <> '' then
                Employee."Phone No." := EmployeeBioDataChange."Phone Number";
            if EmployeeBioDataChange."Personal E-mail" <> '' then
                Employee."Personal E-mail" := EmployeeBioDataChange."Personal E-mail";
            Employee.Modify(true);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Change Request Management", 'IanCreateNewEmployeeContract', '', false, false)]
    local procedure IanCreateNewContract(var EmpChangeReq: Record "Employee Change Request")
    var
        NewEmployeeDonors: Record "New Employee Donors";
        EmployeeDonors: Record "Employee Donors";
        ContractChangeLine: Record "Contract Change Lines";
        EmployeeContractDetails: Record "Employee Contract Details";
        ContractConditions: Record "Contract Conditions";
        ContractChangeConditions: Record "Contract Change Conditions";
        Employee: Record Employee;
        EmploymentContract: Record "Employment Contract";
        EmployeePayrollScales: Record "Employee Payroll Scales";
    begin
        if not (EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"New Contract"]) then
            exit;

        IanOnBeforeCreateNewEmployeeContract(EmpChangeReq);

        ContractChangeLine.Reset();
        ContractChangeLine.SetRange("Change No", EmpChangeReq."No.");
        ContractChangeLine.SetRange("Employee No", EmpChangeReq."Employee No");
        if ContractChangeLine.FindSet() then begin
            repeat
                if Employee.Get(EmpChangeReq."Employee No") then begin
                    Employee."Employment Date" := ContractChangeLine."Contract Start Date";
                    Employee."Probation Period" := ContractChangeLine."Probation Period";
                    Employee."End of Probation Period" := CalcDate(ContractChangeLine."Probation Period", Employee."Employment Date");
                    Employee."End of Probation Period" := CalcDate('-1D', Employee."End of Probation Period");
                    Employee."Notice Period" := ContractChangeLine."Notice Period";
                    EmploymentContract.Get(ContractChangeLine."Contract Code");
                    if EmploymentContract."Contract Type" in [EmploymentContract."Contract Type"::"Long Term"] then begin
                        Employee."Long Term" := true;
                        EmployeePayrollScales.Get(Employee.Grade);
                        if EmploymentContract.Medical then begin
                            Employee."Date of joining Medical Scheme" := Employee."Employment Date";
                            Employee."Covered Medically" := Employee."Covered Medically"::Yes;
                            Employee."Inpatient Ward Entitlement" := EmployeePayrollScales."Inpatient Ward Entitlement";
                            Employee."Inpatient Word Entitlment" := EmployeePayrollScales."Inpatient Ward Entitlement";
                        end;
                    end;
                    Employee.Modify(true);
                end;
                EmployeeContractDetails.Init;
                EmployeeContractDetails.TransferFields(ContractChangeLine);
                EmployeeContractDetails.Insert;
                NewEmployeeDonors.Reset();
                NewEmployeeDonors.SetRange("Contract Code", ContractChangeLine."Contract Code");
                NewEmployeeDonors.SetRange("Employee No", ContractChangeLine."Employee No");
                NewEmployeeDonors.SetRange("Contract Line No", ContractChangeLine."Line No");
                if NewEmployeeDonors.FindSet then begin
                    repeat
                        EmployeeDonors.Init;
                        EmployeeDonors.TransferFields(NewEmployeeDonors);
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
            until ContractChangeLine.Next() = 0;
        end;
        IanOnAfterCreateNewEmployeeContract(EmpChangeReq);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleaseChangeRequest', '', false, false)]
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
        ContractChangeLineCopy2: Record "Contract Change Lines";
    begin
        if not (EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"Contract Renewal"]) then
            exit;

        ContractChangeLine.Reset();
        ContractChangeLine.SetRange("Change No", EmpChangeReq."No.");
        ContractChangeLine.SetRange(Status, ContractChangeLine.Status::Current);
        if ContractChangeLine.FindFirst() then
            if not IanCheckIfContractExpiresTodayorHasExpired(ContractChangeLine) then begin
                ContractChangeLineCopy2.Reset();
                ContractChangeLineCopy2.SetRange("Change No", EmpChangeReq."No.");
                ContractChangeLineCopy2.SetRange(Status, ContractChangeLineCopy2.Status::New);
                ContractChangeLineCopy2.SetFilter("Contract Code", '<>%1', '');
                if ContractChangeLineCopy2.FindFirst() then begin
                    EmployeeContractDetails.Init;
                    EmployeeContractDetails.TransferFields(ContractChangeLineCopy2);
                    EmployeeContractDetails."Contract Status" := EmployeeContractDetails."Contract Status"::Inactive;
                    EmployeeContractDetails.Insert;


                    NewEmployeeDonors.Reset();
                    NewEmployeeDonors.SetRange("Contract Code", ContractChangeLineCopy2."Contract Code");
                    NewEmployeeDonors.SetRange("Employee No", ContractChangeLineCopy2."Employee No");
                    NewEmployeeDonors.SetRange("Contract Line No", ContractChangeLineCopy2."Line No");
                    if NewEmployeeDonors.FindSet then begin
                        repeat
                            EmployeeDonors.Init;
                            EmployeeDonors.TransferFields(NewEmployeeDonors);
                            EmployeeDonors.Insert;
                        until NewEmployeeDonors.Next = 0;
                    end;

                    ContractChangeConditions.Reset();
                    ContractChangeConditions.SetRange("Contract Line No", ContractChangeLineCopy2."Line No");
                    ContractChangeConditions.SetRange("Employee No", ContractChangeLineCopy2."Employee No");
                    if ContractChangeConditions.FindSet then begin
                        repeat
                            ContractConditions.Init;
                            ContractConditions.TransferFields(ContractChangeConditions);
                            ContractConditions.Insert;
                        until ContractChangeConditions.Next = 0;
                    end;
                end;
                exit;
            end;

        ContractChangeLine.Reset();
        ContractChangeLine.SetRange("Change No", EmpChangeReq."No.");
        ContractChangeLine.SetRange(Status, ContractChangeLine.Status::New);
        ContractChangeLine.SetFilter("Contract Code", '<>%1', '');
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
                    Employee.Get(ContractChangeLine."Employee No");
                    Employee."Long Term" := true;
                    Employee.Modify(true);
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
            EmployeeContractDetails.Insert;


            NewEmployeeDonors.Reset();
            NewEmployeeDonors.SetRange("Contract Code", ContractChangeLine."Contract Code");
            NewEmployeeDonors.SetRange("Employee No", ContractChangeLine."Employee No");
            NewEmployeeDonors.SetRange("Contract Line No", ContractChangeLine."Line No");
            if NewEmployeeDonors.FindSet then begin
                repeat
                    EmployeeDonors.Init;
                    EmployeeDonors.TransferFields(NewEmployeeDonors);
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

    local procedure IanCopyDonors(var EmployeeDonors: Record "Employee Donors"; var NewEmployeeDonors: Record "New Employee Donors"; ContractCode: Code[20]; LineNo: Integer)
    begin
        NewEmployeeDonors.Init;
        NewEmployeeDonors.TransferFields(EmployeeDonors);
        NewEmployeeDonors."Contract Code" := ContractCode;
        NewEmployeeDonors."Contract Line No" := LineNo;
        NewEmployeeDonors.Insert;
    end;

    local procedure IanCopyConditions(var ContractChangeConditions: Record "Contract Change Conditions"; var ContractConditions: Record "Contract Conditions"; ChangeCode: Code[20]; LineNo: Integer)
    begin
        ContractChangeConditions.Init;
        ContractChangeConditions.TransferFields(ContractConditions);
        ContractChangeConditions."Contract Line No" := LineNo;
        ContractChangeConditions."Change No" := ChangeCode;
        ContractChangeConditions.Insert;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleaseChangeRequest', '', false, false)]
    local procedure IanChangeEmployeeScales(var EmpChangeReq: Record "Employee Change Request")
    var
        EmployeeContractDetails: Record "Employee Contract Details";
        Employee: Record Employee;
        ContractChangeLines: Record "Contract Change Lines";
        PayrollSalaryCard: Record "Payroll Salary Card";
    begin
        if not (EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"Employment Terms"]) then
            exit;
        Employee.Get(EmpChangeReq."Employee No");
        Employee.Grade := EmpChangeReq."New Grade";
        Employee.Pointer := EmpChangeReq."New Step";
        Employee."Payroll Grade" := EmpChangeReq."New Salary Grade";
        Employee.Modify(true);

        ContractChangeLines.Reset();
        ContractChangeLines.SetRange("Change No", EmpChangeReq."No.");
        if ContractChangeLines.FindFirst() then begin
            PayrollSalaryCard.Get(EmpChangeReq."Employee No");
            PayrollSalaryCard."Basic Pay" := ContractChangeLines."New Salary";
            PayrollSalaryCard.Modify(true);

            EmployeeContractDetails.Reset();
            EmployeeContractDetails.SetRange("Employee No", EmpChangeReq."Employee No");
            EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
            if EmployeeContractDetails.FindFirst() then begin
                EmployeeContractDetails.Grade := EmpChangeReq."New Grade";
                EmployeeContractDetails.Pointer := EmpChangeReq."New Step";
                EmployeeContractDetails.Salary := ContractChangeLines."New Salary";
                EmployeeContractDetails.Modify(true);
            end;
        end;
    end;

    [IntegrationEvent(false, false)]
    procedure IanCreateNewEmployeeContract(var EmpChangeReq: Record "Employee Change Request")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnBeforeCreateNewEmployeeContract(var EmpChangeReq: Record "Employee Change Request")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnAfterCreateNewEmployeeContract(var EmpChangeReq: Record "Employee Change Request")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Change Request Management", 'IanOnBeforeCreateNewEmployeeContract', '', false, false)]
    procedure IanRunChecksOnCreateNewEmployeeContract(var EmpChangeReq: Record "Employee Change Request")
    var
        NewEmployeeDonors: Record "New Employee Donors";
        ContractChangeLines: Record "Contract Change Lines";
        Donors: Record "Donor List";
        ContractEndDate: Date;
    begin
        if not (EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"New Contract"]) then
            exit;
        ContractChangeLines.Reset();
        ContractChangeLines.SetRange("Change No", EmpChangeReq."No.");
        if not ContractChangeLines.FindFirst() then
            Error('You have to specify a contract');

        ContractChangeLines.Reset();
        ContractChangeLines.SetRange("Change No", EmpChangeReq."No.");
        ContractChangeLines.SetRange("Employee No", EmpChangeReq."Employee No");
        if ContractChangeLines.FindFirst() then begin
            ContractChangeLines.TestField("Contract Code");
            ContractChangeLines.TestField("Contract Period");
            ContractChangeLines.TestField("Contract Start Date");
            ContractChangeLines.TestField("Contract End Date");
            ContractEndDate := ContractChangeLines."Contract End Date";
        end;


        ContractChangeLines.Reset();
        ContractChangeLines.SetRange("Change No", EmpChangeReq."No.");
        ContractChangeLines.SetRange("Employee No", EmpChangeReq."Employee No");
        ContractChangeLines.SetRange(Status, ContractChangeLines.Status::New);
        if ContractChangeLines.FindFirst() then begin
            ContractEndDate := ContractChangeLines."Contract End Date";
        end;

        // NewEmployeeDonors.Reset();
        // NewEmployeeDonors.SetRange("Employee No", EmpChangeReq."Employee No");
        // NewEmployeeDonors.SetRange("Contract Code", ContractChangeLines."Contract Code");
        // if not NewEmployeeDonors.FindFirst() then
        //     Error('You have to specify atleast one grant');


        NewEmployeeDonors.Reset();
        NewEmployeeDonors.SetRange("Employee No", EmpChangeReq."Employee No");
        NewEmployeeDonors.SetRange("Contract Code", ContractChangeLines."Contract Code");
        if NewEmployeeDonors.FindSet then begin
            NewEmployeeDonors.CalcSums(Percentage);
            if NewEmployeeDonors.Percentage < 100 then
                Error('Grant allocation cannot be less than 100%');
        end;

        NewEmployeeDonors.Reset();
        NewEmployeeDonors.SetRange("Employee No", EmpChangeReq."Employee No");
        NewEmployeeDonors.SetRange("Contract Code", ContractChangeLines."Contract Code");
        NewEmployeeDonors.SetFilter(Percentage, '=%1', 100);
        if NewEmployeeDonors.FindFirst() then begin
            if Donors.Get(NewEmployeeDonors."Donor Code") then
                if Donors."Grant End Date" < ContractEndDate then
                    Error('The selected grant [%1] will end on [%2]', Donors."Donor Name", Donors."Grant End Date");
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Change Request Management", 'IanOnAfterCreateNewEmployeeContract', '', false, false)]
    local procedure IanChangeStatusOfNewContract(var EmpChangeReq: Record "Employee Change Request")
    begin
        EmpChangeReq.Status := EmpChangeReq.Status::Executed;
        if EmpChangeReq.Modify then
            Message('Contract Successfully created');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Change Request Management", 'IanOnBeforeCreateNewEmployeeContract', '', false, false)]
    procedure IanRunChecksOnContractRenewalEmployeeContract(var EmpChangeReq: Record "Employee Change Request")
    var
        NewEmployeeDonors: Record "New Employee Donors";
        ContractChangeLines: Record "Contract Change Lines";
    begin
        if not (EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"Contract Renewal"]) then
            exit;
        ContractChangeLines.Reset();
        ContractChangeLines.SetRange("Change No", EmpChangeReq."No.");
        ContractChangeLines.SetRange(Status, ContractChangeLines.Status::New);
        ContractChangeLines.SetRange("Employee No", EmpChangeReq."Employee No");
        if not ContractChangeLines.FindFirst() then
            Error('You have to specify a contract');

        ContractChangeLines.Reset();
        ContractChangeLines.SetRange("Change No", EmpChangeReq."No.");
        ContractChangeLines.SetRange(Status, ContractChangeLines.Status::New);
        ContractChangeLines.SetRange("Employee No", EmpChangeReq."Employee No");
        ContractChangeLines.SetFilter("Contract Code", '<>%1', '');
        if ContractChangeLines.FindFirst() then begin
            ContractChangeLines.TestField("Contract Code");
            ContractChangeLines.TestField("Contract Period");
            ContractChangeLines.TestField("Contract Start Date");
            ContractChangeLines.TestField("Contract End Date");

            // NewEmployeeDonors.Reset();
            // NewEmployeeDonors.SetRange("Employee No", EmpChangeReq."Employee No");
            // NewEmployeeDonors.SetRange("Contract Code", ContractChangeLines."Contract Code");
            // NewEmployeeDonors.SetRange("Change No", ContractChangeLines."Change No");
            // if not NewEmployeeDonors.FindFirst() then
            //     Error('You have to specify atleast one grant');


            NewEmployeeDonors.Reset();
            NewEmployeeDonors.SetRange("Employee No", EmpChangeReq."Employee No");
            NewEmployeeDonors.SetRange("Contract Code", ContractChangeLines."Contract Code");
            NewEmployeeDonors.SetRange("Change No", ContractChangeLines."Change No");
            if NewEmployeeDonors.FindSet then begin
                NewEmployeeDonors.CalcSums(Percentage);
                if NewEmployeeDonors.Percentage < 100 then
                    Error('Grant allocation cannot be less than 100%');
            end;
        end;
    end;

    local procedure IanCheckIfContractExpiresTodayorHasExpired(ContractChangeLines: Record "Contract Change Lines"): Boolean
    var
        EmployeeContractDetails: Record "Contract Change Lines";
    begin
        if ContractChangeLines."Contract End Date" <= Today then
            exit(true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", 'IanOnAfterReleaseChangeRequest', '', false, false)]
    local procedure IanChangeContractConditions(var EmpChangeReq: Record "Employee Change Request")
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
        ContractChangeLineCopy2: Record "Contract Change Lines";
        ok: Boolean;
    begin
        if not (EmpChangeReq."Nature of Change" in [EmpChangeReq."Nature of Change"::"Contract Change Condition"]) then
            exit;

        ContractChangeLine.Reset();
        ContractChangeLine.SetRange("Change No", EmpChangeReq."No.");
        ContractChangeLine.SetRange(Status, ContractChangeLine.Status::Current);
        if ContractChangeLine.FindFirst() then begin
            ContractChangeLineCopy2.Reset();
            ContractChangeLineCopy2.SetRange("Change No", EmpChangeReq."No.");
            ContractChangeLineCopy2.SetRange(Status, ContractChangeLineCopy2.Status::New);
            if ContractChangeLineCopy2.FindFirst() then begin
                EmployeeContractDetails.Init;
                EmployeeContractDetails.TransferFields(ContractChangeLineCopy2);
                EmployeeContractDetails."Contract Status" := EmployeeContractDetails."Contract Status"::Active;
                EmployeeContractDetails.Insert;


                NewEmployeeDonors.Reset();
                NewEmployeeDonors.SetRange("Contract Code", ContractChangeLineCopy2."Contract Code");
                NewEmployeeDonors.SetRange("Employee No", ContractChangeLineCopy2."Employee No");
                NewEmployeeDonors.SetRange("Contract Line No", ContractChangeLineCopy2."Line No");
                if NewEmployeeDonors.FindSet then begin
                    repeat
                        EmployeeDonors.Init;
                        EmployeeDonors.TransferFields(NewEmployeeDonors);
                        EmployeeDonors.Insert;
                    until NewEmployeeDonors.Next = 0;
                end;

                ContractChangeConditions.Reset();
                ContractChangeConditions.SetRange("Contract Line No", ContractChangeLineCopy2."Line No");
                ContractChangeConditions.SetRange("Employee No", ContractChangeLineCopy2."Employee No");
                if ContractChangeConditions.FindSet then begin
                    repeat
                        ContractConditions.Init;
                        ContractConditions.TransferFields(ContractChangeConditions);
                        ContractConditions.Insert;
                    until ContractChangeConditions.Next = 0;
                end;
            end;
        end;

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
                    Employee.Get(ContractChangeLine."Employee No");
                    Employee."Long Term" := true;
                    Employee.Modify(true);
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
                    ok := EmployeeContractDetails.Modify(true);
                end;
            end;
        end;
    end;
}

