codeunit 52203445 "Disable Accounts"
{

    trigger OnRun()
    begin
        IanRunThroughPostedLeaves(Today);
    end;

    local procedure IanRunThroughPostedLeaves(LeaveStartDate: Date)
    var
        leaveApplication: Record "leave Application";
        UserSetup: Record "User Setup";
        Employee: Record Employee;
    begin
        leaveApplication.Reset();
        leaveApplication.SetRange("Start Date", LeaveStartDate);
        leaveApplication.SetRange(Posted, true);
        leaveApplication.SetRange(Status, leaveApplication.Status::Approved);
        if leaveApplication.FindSet then begin
            repeat
                UserSetup.Reset();
                UserSetup.SetRange("Employee No.", leaveApplication."Employee No");
                if UserSetup.FindFirst() then
                    IanDisableUserId(UserSetup."User ID");
            until leaveApplication.Next = 0;
        end;
    end;

    local procedure IanDisableUserId(UserIdToLock: Code[70])
    var
        UserTable: Record User;
    begin
        UserTable.Reset();
        UserTable.SetRange("User Name", UserIdToLock);
        if UserTable.FindFirst() then begin
            UserTable.State := UserTable.State::Disabled;
            UserTable.Modify(true);
        end
    end;

    local procedure IanHasApprovedCOC(EmpNo: Code[20]): Boolean
    begin
    end;

    local procedure IanActivateContract(ContractLineNo: Integer; EmpNo: Code[20]; ContractCode: Code[20])
    var
        EmployeeContractDetails: Record "Employee Contract Details";
        Employee: Record Employee;
        EmploymentContract: Record "Employment Contract";
        SalaryScalePointers: Record "Salary Scale Pointers";
        PayrollSalaryCard: Record "Payroll Salary Card";
        EmployeePayrollScales: Record "Employee Payroll Scales";
    begin
        EmployeeContractDetails.Reset();
        EmployeeContractDetails.SetRange("Line No", ContractLineNo);
        EmployeeContractDetails.SetRange("Employee No", EmpNo);
        EmployeeContractDetails.SetRange("Contract Code", ContractCode);
        if EmployeeContractDetails.FindFirst() then begin
            EmployeeContractDetails."Contract Status" := EmployeeContractDetails."Contract Status"::Active;
            EmployeeContractDetails.Modify(true);
            if Employee.Get(EmpNo) then begin
                Employee."Notice Period" := EmployeeContractDetails."Notice Period";
                Employee.Validate(Grade, EmployeeContractDetails.Grade);
                Employee.Pointer := EmployeeContractDetails.Pointer;
                Employee."Payroll Grade" := EmployeeContractDetails.Grade + '.' + EmployeeContractDetails.Pointer;
                Employee."Payroll Scale" := EmployeeContractDetails.Grade + '.' + EmployeeContractDetails.Pointer;
                if SalaryScalePointers.Get(EmployeeContractDetails.Grade, EmployeeContractDetails.Pointer) then
                    if PayrollSalaryCard.Get(EmpNo) then begin
                        PayrollSalaryCard."Basic Pay" := SalaryScalePointers."Basic Pay";
                        PayrollSalaryCard.Modify(true);
                    end;
                Employee.Validate("Job Title", EmployeeContractDetails."Job Title");
                Employee.Modify(true);
            end;
            if EmploymentContract.Get(EmployeeContractDetails."Contract Code") then begin
                if EmploymentContract."Contract Type" in [EmploymentContract."Contract Type"::"Long Term"] then begin
                    Employee.Get(EmpNo);
                    Employee."Long Term" := true;
                    Employee.Modify(true);
                end;
                if EmploymentContract."Contract Type" in [EmploymentContract."Contract Type"::"Long Term"] then begin
                    Employee."Long Term" := true;
                    if EmploymentContract.Medical then begin
                        Employee."Covered Medically" := Employee."Covered Medically"::Yes;
                        if EmployeePayrollScales.Get(EmployeeContractDetails.Grade) then
                            Employee."Inpatient Ward Entitlement" := EmployeePayrollScales."Inpatient Ward Entitlement";
                    end;
                    Employee.Modify(true);
                end;
            end;
        end;
    end;

    local procedure IanUpdateEmployeeDetails()
    begin
    end;
}

