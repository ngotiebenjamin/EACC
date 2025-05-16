report 52203448 "Employee contract Details"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employee contract Details.rdlc';

    dataset
    {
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
            column(GrantDetails; GrantDetails)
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
                column(EMail_Employee; Employee."E-Mail")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                GrantDetails := '';
                EmployeeDonorsVar.Reset();
                EmployeeDonorsVar.SetRange("Contract Code", "Employee Contract Details"."Contract Code");
                EmployeeDonorsVar.SetRange("Contract Line No", "Employee Contract Details"."Line No");
                EmployeeDonorsVar.SetRange("Grant Status", EmployeeDonorsVar."Grant Status"::Active);
                if EmployeeDonorsVar.FindSet then begin
                    GrantDetails := '';
                    repeat
                        GrantDetails += EmployeeDonorsVar."Donor Code" + ' : ' + Format(EmployeeDonorsVar.Percentage) + '% & ';
                    until EmployeeDonorsVar.Next = 0;
                    if GrantDetails <> '' then
                        GrantDetails := DelStr(GrantDetails, StrLen(GrantDetails) - 1, 1);
                end;
            end;

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
                ReportFilters := "Employee Contract Details".GetFilters;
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

    var
        CompanyInformation: Record "Company Information";
        ReportFilters: Text;
        GrantDetails: Text;
        EmployeeDonorsVar: Record "Employee Donors";
}

