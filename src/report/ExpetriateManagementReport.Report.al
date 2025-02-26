report 52203483 "Expetriate Management Report"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Expetriate Management Report.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = WHERE(Status = CONST(Active), "Type of Employee" = FILTER("Expertriate-Payable" | "Expertriate-Non-Payable"));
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
            }
            column(CompanyPostCode; CompanyInformation."Post Code")
            {
            }
            column(PermitNo; PermitNo)
            {
            }
            column(PermitExpDate; PermitExpDate)
            {
            }
            column(PermitRenewaldate; PermitRenewaldate)
            {
            }
            column(Division; Division)
            {
            }
            column(Department; Department)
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
            column(NHIFNumber_Employee; Employee."NHIF Number")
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
            column(LineManagerName_Employee; Employee."Line Manager Name")
            {
            }
            column(OverviewManagerName_Employee; Employee."Overview Manager Name")
            {
            }
            column(GlobalDimension5Code_Employee; Employee."Global Dimension 5 Code")
            {
            }
            column(Age_Employee; Employee.Age)
            {
            }
            column(PassportNumber_Employee; Employee."Passport Number")
            {
            }

            trigger OnAfterGetRecord()
            begin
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

                PermitNo := '';
                PermitExpDate := 0D;
                PermitRenewaldate := 0D;
                WorkPermits.Reset();
                WorkPermits.SetRange("Employee No", Employee."No.");
                WorkPermits.SetRange("Permit Status", WorkPermits."Permit Status"::Active);
                if WorkPermits.FindFirst() then begin
                    PermitNo := WorkPermits."Permit No";
                    PermitExpDate := WorkPermits."Expiry Date";
                    PermitRenewaldate := WorkPermits."Renewal Date";
                end;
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
        PermitNo: Code[10];
        PermitExpDate: Date;
        PermitRenewaldate: Date;
        WorkPermits: Record "Work Permits";
}

