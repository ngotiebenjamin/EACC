report 52203472 "Employee Serving Notice"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employee Serving Notice.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = WHERE("Serving Notice" = CONST(true), Status = CONST(Active));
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
            column(ServingNotice_Employee; Employee."Serving Notice")
            {
            }
            column(DateServingNotice_Employee; Employee."Start of Notice")
            {
            }
            column(EndofNotice_Employee; Employee."End of Notice")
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

            trigger OnAfterGetRecord()
            begin
                if Employee."End of Notice" < Today then
                    CurrReport.Skip;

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
}

