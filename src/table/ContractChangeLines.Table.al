table 52203459 "Contract Change Lines"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if EmployeesHR.Get("Employee No") then begin
                    "Employee Name" := EmployeesHR."Full Name";
                    "Job Title" := EmployeesHR."Job Description";
                    "Employee Title" := EmployeesHR.Title;
                    Grade := EmployeesHR.Grade;
                    Pointer := EmployeesHR.Pointer;
                    Validate("Line Manager", EmployeesHR."Manager No.");
                    "Employee Title" := EmployeesHR.Title;
                    "Job Code" := EmployeesHR."Job Title";
                    if EmployeePayrollScales.Get(Grade) then begin
                        //"Notice Period":=EmployeePayrollScales."Notice Period";
                        "Probation Notice Period" := EmployeePayrollScales."Probation Notice Period";
                    end;
                    if PayrollSalaryCard.Get("Employee No") then
                        Salary := PayrollSalaryCard."Basic Pay";
                    //    EmployeeContractDetails.Reset();
                    //    EmployeeContractDetails.SETRANGE("Employee No",Rec."Employee No");
                    //    EmployeeContractDetails.SETRANGE("Contract Status",EmployeeContractDetails."Contract Status"::Active);
                    //    IF EmployeeContractDetails.FindFirst() then
                    //      "Contract Start Date":=CALCDATE('+1D',EmployeeContractDetails."Contract End Date");
                    //    COMMIT;
                end;
            end;
        }
        field(2; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Contract Code"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Employment Contract".Code;

            trigger OnValidate()
            var
                Employee: Record Employee;
            begin
                if EmploymentContract.Get("Contract Code") then begin
                    "Contract Description" := EmploymentContract.Description;
                    "Notice Period" := EmploymentContract."Notice Period";
                    "Probation Period" := EmploymentContract."Probation period";
                    EmployeeContractDetails.Reset();
                    EmployeeContractDetails.SetRange("Employee No", Rec."Employee No");
                    EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
                    if EmployeeContractDetails.FindFirst() then begin
                        "Contract Start Date" := CalcDate('+1D', EmployeeContractDetails."Contract End Date");
                        //Rec.MODIFY(TRUE);
                    end;
                    EmployeePayrollScales.Get(Grade);
                    if EmploymentContract."Contract Type" in [EmploymentContract."Contract Type"::"Long Term"] then
                        if EmployeePayrollScales."Notice Period" <> "Notice Period" then
                            "Notice Period" := EmployeePayrollScales."Notice Period";
                    "Contract Period" := EmploymentContract."Contract Period";
                end;
                EmployeeChangeRequest.Get("Change No");
                Employee.Get(EmployeeChangeRequest."Employee No");
                Department := Employee."Global Dimension 1 Code";
                // Message(Employee."Global Dimension 1 Code");
            end;
        }
        field(4; "Contract Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Contract Period"; DateFormula)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if Format("Contract Period") <> '' then begin
                    TestField("Contract Start Date");
                    "Contract End Date" := CalcDate("Contract Period", "Contract Start Date");
                    "Contract End Date" := CalcDate('-1D', "Contract End Date");
                    EmploymentContract.Get("Contract Code");
                    EndDate := 0D;
                    EndDate := CalcDate('1Y-2D', "Contract Start Date");
                    if EmploymentContract."Contract Type" in [EmploymentContract."Contract Type"::"Long Term"] then
                        if "Contract End Date" <= EndDate then
                            Error('Should be more than one year');

                    EndDate := 0D;
                    EndDate := CalcDate('1Y-2D', "Contract Start Date");
                    if EmploymentContract."Contract Type" in [EmploymentContract."Contract Type"::"Short Term"] then
                        if "Contract End Date" > EndDate then
                            Error('Should be more than less than an year');
                end;

                HumanResourcesSetup.Get;
                if EmployeesHR.Get("Employee No") then begin
                    EmployeesHR.TestField("Birth Date");
                    if CalcDate(HumanResourcesSetup."Retirement Age", EmployeesHR."Birth Date") < "Contract End Date" then
                        Error('You cannot create a contract past retirement age');
                end;
            end;
        }
        field(6; "Contract Start Date"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Contract Start Date" = 0D then
                    exit;
                if EmployeeChangeRequest.Get("Change No") then begin
                    if EmployeeChangeRequest."Nature of Change" in [EmployeeChangeRequest."Nature of Change"::"Contract Renewal"] then begin
                        EmployeeContractDetails.Reset();
                        EmployeeContractDetails.SetRange("Employee No", Rec."Employee No");
                        EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
                        //        IF EmployeeContractDetails.FindFirst() then
                        //          IF ("Contract Start Date"<>CALCDATE('1D',EmployeeContractDetails."Contract End Date")) AND (EmployeeContractDetails."Contract End Date"<>0D) THEN
                        //              ERROR('Start date must be equal to the previous contract end date')
                    end;
                end;

                EmployeeChangeRequest.Reset();
                EmployeeChangeRequest.SetRange("Approval Status", EmployeeChangeRequest."Approval Status"::Approved);
                EmployeeChangeRequest.SetRange("Employee No", Rec."Employee No");
                if EmployeeChangeRequest.FindFirst() then begin
                    repeat
                        ContractChangeLines.Reset();
                        ContractChangeLines.SetRange("Employee No", Rec."Employee No");
                        ContractChangeLines.SetRange(Status, ContractChangeLines.Status::New);
                    //ContractChangeLines.SETFILTER("Contract Start Date",'%1..%2',);
                    until EmployeeChangeRequest.Next = 0;
                end;


                Validate("Contract Period");
            end;
        }
        field(7; "Contract End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(8; "Job Title"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(9; Grade; Text[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "Employee Payroll Scales".Scale;
        }
        field(10; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(11; "Current Contract"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(12; "Notice Period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(13; Salary; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(14; "Line Manager"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if EmployeesHR.Get("Line Manager") then begin
                    "Manager Name" := EmployeesHR."Full Name";
                end;
            end;
        }
        field(15; "Manager Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(16; Department; Code[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Global Dimension 1 Code" where("No." = field("Employee No")));
            Editable = false;
        }
        field(17; "Contract Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Active,Inactive';
            OptionMembers = Active,Inactive;
        }
        field(18; Pointer; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "Salary Scale Pointers".Pointer WHERE(Scale = FIELD(Grade));

            trigger OnValidate()
            begin
                if Pointer = '' then
                    exit;
                TestField(Grade);
                SalaryScalePointers.Get(Grade, Pointer);
                Salary := SalaryScalePointers."Basic Pay";
            end;
        }
        field(19; "Employee Title"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(70000; "Change No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(70001; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Current,New';
            OptionMembers = Current,New;
        }
        field(70003; "New Salary"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(70004; "Probation Period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(70005; "Probation Notice Period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(70006; "Payroll Scale"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(70007; "Job Code"; Code[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "HR Jobs"."Job ID" WHERE(Status = CONST(Approved));

            trigger OnValidate()
            begin
                if HRJobs.Get("Job Code") then
                    "Job Title" := HRJobs."Job Description";
            end;
        }
    }

    keys
    {
        key(Key1; "Employee No", "Line No", "Change No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        if EmployeeChangeRequest.Get("Change No") then begin
            if EmployeeChangeRequest."Nature of Change" in [EmployeeChangeRequest."Nature of Change"::"New Contract"] then begin
                ContractChangeLines.Reset();
                ContractChangeLines.SetRange("Change No", Rec."Change No");
                if ContractChangeLines.FindSet then
                    if ContractChangeLines.Count > 1 then
                        Error('You cannot create more than one contract');
            end;

            if EmployeeChangeRequest."Nature of Change" in [EmployeeChangeRequest."Nature of Change"::"Contract Renewal"] then begin
                ContractChangeLines.Reset();
                ContractChangeLines.SetRange("Change No", Rec."Change No");
                ContractChangeLines.SetRange(Status, ContractChangeLines.Status::New);
                ContractChangeLines.SetFilter("Contract Code", '<>%1', '');
                if ContractChangeLines.FindFirst() then
                    if ContractChangeLines.Count > 1 then
                        Error('You cannot create more than one contract');
            end;
        end;
        Validate("Employee No");
    end;

    var
        EmploymentContract: Record "Employment Contract";
        EmployeesHR: Record Employee;
        PayrollSalaryCard: Record "Payroll Salary Card";
        EmployeePayrollScales: Record "Employee Payroll Scales";
        EmployeeChangeRequest: Record "Employee Change Request";
        ContractChangeLines: Record "Contract Change Lines";
        EndDate: Date;
        StartDate: Date;
        HRJobs: Record "HR Jobs";
        EmployeeContractDetails: Record "Employee Contract Details";
        EmployeeDonors: Record "Employee Donors";
        NewEmployeeDonors: Record "New Employee Donors";
        SalaryScalePointers: Record "Salary Scale Pointers";
        HumanResourcesSetup: Record "Human Resources Setup";
}

