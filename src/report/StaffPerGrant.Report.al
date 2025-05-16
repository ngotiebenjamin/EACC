report 52203582 "Staff Per Grant"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Staff Per Grant.rdlc';

    dataset
    {
        dataitem("Employee Donors"; "Employee Donors")
        {
            column(EmployeeNo_EmployeeDonors; "Employee Donors"."Employee No")
            {
            }
            column(DonorCode_EmployeeDonors; "Employee Donors"."Donor Code")
            {
            }
            column(DonorName_EmployeeDonors; "Employee Donors"."Donor Name")
            {
            }
            column(Percentage_EmployeeDonors; "Employee Donors".Percentage)
            {
            }
            dataitem("Employee Contract Details"; "Employee Contract Details")
            {
                DataItemTableView = WHERE("Contract Status" = CONST(Active));
                RequestFilterFields = "Employee No", "Contract Code", "Contract Start Date", "Contract End Date";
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
                column(CompanyLocation; CompanyInformation."Location Code")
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
                column(EmployeeNo_EmployeeContractDetails; "Employee Contract Details"."Employee No")
                {
                }
                column(EmployeeName_EmployeeContractDetails; "Employee Contract Details"."Employee Name")
                {
                }
                column(ContractCode_EmployeeContractDetails; "Employee Contract Details"."Contract Code")
                {
                }
                column(ContractDescription_EmployeeContractDetails; "Employee Contract Details"."Contract Description")
                {
                }
                column(ContractPeriod_EmployeeContractDetails; "Employee Contract Details"."Contract Period")
                {
                }
                column(ContractStartDate_EmployeeContractDetails; "Employee Contract Details"."Contract Start Date")
                {
                }
                column(ContractEndDate_EmployeeContractDetails; "Employee Contract Details"."Contract End Date")
                {
                }
                column(JobTitle_EmployeeContractDetails; "Employee Contract Details"."Job Title")
                {
                }
                column(Grade_EmployeeContractDetails; "Employee Contract Details".Grade)
                {
                }
                column(LineNo_EmployeeContractDetails; "Employee Contract Details"."Line No")
                {
                }
                column(CurrentContract_EmployeeContractDetails; "Employee Contract Details"."Current Contract")
                {
                }
                column(NoticePeriod_EmployeeContractDetails; "Employee Contract Details"."Notice Period")
                {
                }
                column(Salary_EmployeeContractDetails; "Employee Contract Details".Salary)
                {
                }
                column(LineManager_EmployeeContractDetails; "Employee Contract Details"."Supervisor One")
                {
                }
                column(ManagerName_EmployeeContractDetails; "Employee Contract Details"."Manager Name")
                {
                }
                column(Department_EmployeeContractDetails; "Employee Contract Details".Department)
                {
                }
                column(ContractStatus_EmployeeContractDetails; "Employee Contract Details"."Contract Status")
                {
                }
                column(Pointer_EmployeeContractDetails; "Employee Contract Details".Pointer)
                {
                }
                column(EmployeeTitle_EmployeeContractDetails; "Employee Contract Details"."Employee Title")
                {
                }
                column(ReportFilters; ReportFilters)
                {
                }
                dataitem(Employee; Employee)
                {
                    DataItemLink = "No." = FIELD("Employee No");
                    column(GlobalDimension5Code_Employee; Employee."Global Dimension 5 Code")
                    {
                    }
                    column(Gender_Employee; Employee.Gender)
                    {
                    }
                    column(CostCenterCode_Employee; Employee."Cost Center Code")
                    {
                    }
                }

                trigger OnPreDataItem()
                begin
                    CompanyInformation.Get;
                    CompanyInformation.CalcFields(Picture);
                    ReportFilters := "Employee Contract Details".GetFilters;
                end;
            }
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

    var
        CompanyInformation: Record "Company Information";
        ReportFilters: Text;
}

