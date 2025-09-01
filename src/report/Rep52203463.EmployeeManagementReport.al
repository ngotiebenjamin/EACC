report 52203463 "Employee Management Report"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employee Management Report.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "No.", "Employment Date", "Active Contract Code", "Contract Start Date", "Contract End Date", Title;
            column(CompanyName; CompanyInformation.Name)
            {
            }
            column(CompanyPicture; CompanyInformation.Picture)
            {
            }
            column(CompanyAddress; CompanyInformation.Address)
            {
            }
            column(CompanyPhone; CompanyInformation."Phone No.")
            {
            }
            column(CompanyLocation; CompanyInformation.Location)
            {
            }
            column(CompanyEmail; CompanyInformation."E-Mail")
            {
            }
            column(CompanyWebsite; CompanyInformation."E-Mail")
            {
                IncludeCaption = true;
            }
            column(CompanyPostCode; CompanyInformation."Post Code")
            {
            }
            column(Directorate_Name; "Directorate Name")
            {

            }
            column(Department; Department)
            {
            }
            column(Department_Name; "Department Name")
            {

            }
            column(Division; Division)
            {
            }
            column(Division_Name; "Division Name")
            {

            }
            column(Section; Section)
            {
            }
            column(Unit; Unit)
            {
            }
            column(BasicPay; BasicPay)
            {
            }
            column(Age_Employee; Employee.Age)
            {
            }
            column(Disabled_Employee; Employee.Disabled)
            {
            }
            column(BirthDate_Employee; Employee."Birth Date")
            {
            }
            column(GlobalDimension6Code_Employee; Employee."Global Dimension 6 Code")
            {
            }
            column(ServicePeriod_Employee; Employee."Service Period")
            {
            }
            column(No_Employee; Employee."No.")
            {
            }
            column(FullName_Employee; Employee."Full Name")
            {
            }
            column(EmploymentDate_Employee; Employee."Employment Date")
            {
            }
            column(NationalID_Employee; Employee."National ID")
            {
            }
            column(SHIFNumber_Employee; Employee."SHIF Number")
            {
            }
            column(NSSFNumber_Employee; Employee."NSSF Number")
            {
            }
            column(KRANumber_Employee; Employee."KRA Number")
            {
            }
            column(ReportFilters; ReportFilters)
            {
            }
            column(Grade_Employee; Employee.Grade)
            {
            }
            column(Pointer_Employee; Employee.Pointer)
            {
            }
            column(GlobalDimension2Code_Employee; Employee."Global Dimension 2 Code")
            {
            }
            column(ContractStartDate_Employee; Employee."Contract Start Date")
            {
            }
            column(ContractEndDate_Employee; Employee."Contract End Date")
            {
            }
            column(CostCenterCode_Employee; Employee."Cost Center Code")
            {
            }
            column(PayrollScale_Employee; Employee."Payroll Scale")
            {
            }
            column(JobDescription_Employee; Employee."Job Description")
            {
            }
            column(Gender_Employee; Employee.Gender)
            {
            }
            column(Supervisor; Supervisor)
            {
            }
            column(TypeofEmployee_Employee; Employee."Type of Employee")
            {
            }
            column(EmployeeCategory_Employee; Employee."Employee Category")
            {
            }
            column(EmplymtContractCode_Employee; Employee."Emplymt. Contract Code")
            {
            }
            column(GrantApproverName_Employee; Employee."Grant Approver Name")
            {
            }
            column(LineManagerName_Employee; Employee."Supervisor One Name")
            {
            }
            column(OverviewManagerName_Employee; Employee."Supervisor[2] Name")
            {
            }
            column(GlobalDimension5Code_Employee; Employee."Global Dimension 5 Code")
            {
            }
            column(Grant; Grant)
            {
            }

            trigger OnAfterGetRecord()
            begin

                Grant := '';

                EmployeeContractDetails.Reset();
                EmployeeContractDetails.SetRange("Employee No", Employee."No.");
                EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
                if EmployeeContractDetails.FindFirst() then begin
                    Grant := '';
                    EmployeeDonors.Reset();
                    //EmployeeDonors.SETRANGE("Contract Code",EmployeeContractDetails."Contract Code");
                    EmployeeDonors.SetRange("Employee No", EmployeeContractDetails."Employee No");
                    EmployeeDonors.SetRange("Contract Line No", EmployeeContractDetails."Line No");
                    if EmployeeDonors.FindSet then begin
                        Grant := '';
                        repeat
                            Grant += EmployeeDonors."Donor Code" + ' : ' + Format(EmployeeDonors.Percentage) + '% & ';
                        until EmployeeDonors.Next = 0;
                        if Grant <> '' then
                            Grant := DelStr(Grant, StrLen(Grant) - 1, 1);
                    end;
                end;
                Supervisor := '';
                if EmployeeRec.Get(Employee."Manager No.") then
                    Supervisor := EmployeeRec."Full Name";
                Division := '';
                Department := '';
                Section := '';
                Unit := '';
                DimensionValue.Reset();
                DimensionValue.SetRange("Dimension Code", 'DIVISION');
                DimensionValue.SetRange(Code, Employee."Global Dimension 1 Code");
                if DimensionValue.FindFirst() then
                    Division := DimensionValue.Name;

                DimensionValue.Reset();
                DimensionValue.SetRange("Dimension Code", 'DEPARTMENT');
                DimensionValue.SetRange(Code, Employee."Global Dimension 2 Code");
                if DimensionValue.FindFirst() then
                    Department := DimensionValue.Name;


                DimensionValue.Reset();
                DimensionValue.SetRange("Dimension Code", 'SECTIONS');
                DimensionValue.SetRange(Code, Employee."Global Dimension 3 Code");
                if DimensionValue.FindFirst() then
                    Section := DimensionValue.Name;

                DimensionValue.Reset();
                DimensionValue.SetRange("Dimension Code", 'UNIT');
                DimensionValue.SetRange(Code, Employee."Global Dimension 4 Code");
                if DimensionValue.FindFirst() then
                    Unit := DimensionValue.Name;


                if PayrollSalaryCard.Get(Employee."No.") then
                    BasicPay := PayrollSalaryCard."Basic Pay";
            end;

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
                ReportFilters := Employee.GetFilters;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        ReportFilters := Employee.GetFilters;
    end;

    var
        CompanyInformation: Record "Company Information";
        ReportFilters: Text;
        Supervisor: Text;
        EmployeeRec: Record Employee;
        Division: Text;
        Department: Text;
        Section: Text;
        Unit: Text;
        DimensionValue: Record "Dimension Value";
        BasicPay: Decimal;
        PayrollSalaryCard: Record "Payroll Salary Card";
        Grant: Text;
        EmployeeContractDetails: Record "Employee Contract Details";
        EmployeeDonors: Record "Employee Donors";
}

