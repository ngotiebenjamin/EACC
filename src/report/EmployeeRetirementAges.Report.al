report 52203470 "Employee Retirement Ages"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employee Retirement Ages.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = WHERE(Status = CONST(Active));
            RequestFilterFields = "No.", "Employment Date", "Nature Of Employment";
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
            column(BirthDate_Employee; Employee."Birth Date")
            {
            }
            column(YearsToRetirement; YearsToRetirement)
            {
            }
            column(Age; Age)
            {
            }
            column(ServicePeriod_Employee; Employee."Service Period")
            {
            }
            column(CostCenterCode_Employee; Employee."Cost Center Code")
            {
            }
            column(ContractStartDate_Employee; Employee."Contract Start Date")
            {
            }
            column(ContractEndDate_Employee; Employee."Contract End Date")
            {
            }
            column(JobDescription_Employee; Employee."Job Description")
            {
            }
            column(EmplymtContractCode_Employee; Employee."Emplymt. Contract Code")
            {
            }
            column(GlobalDimension2Code_Employee; Employee."Global Dimension 2 Code")
            {
            }
            column(PayrollScale_Employee; Employee."Payroll Scale")
            {
            }
            column(Gender_Employee; Employee.Gender)
            {
            }
            column(GlobalDimension5Code_Employee; Employee."Global Dimension 5 Code")
            {
            }
            column(DepartmentName_Employee; Employee."Department Name")
            {
            }

            trigger OnAfterGetRecord()
            begin
                YearsToRetirement := '';
                Age := '';
                if Employee."Birth Date" <> 0D then begin
                    Age := HRDates.DetermineAge(Employee."Birth Date", Today);
                    HumanResSetup.Get();
                    HumanResSetup.TestField("Retirement Age");
                    YearsToRetirement := HRDates.DetermineAge(Today, CalcDate(HumanResSetup."Retirement Age", "Birth Date"));
                end;

                if Employee."Employment Date" <> 0D then begin
                    Employee."Service Period" := HRDates.DetermineAge(Employee."Employment Date", Today);
                    Employee.Modify(true);
                end;
            end;

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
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
        HRDates: Codeunit "HR Dates";
        YearsToRetirement: Text;
        Age: Text;
        HumanResourceCommentLine: Record "Human Resource Comment Line";
        HumanResSetup: Record "Human Resources Setup";
        VacantPosisiton: Integer;
}

