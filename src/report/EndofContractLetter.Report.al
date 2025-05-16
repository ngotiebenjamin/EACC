report 52203481 "End of Contract Letter"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/End of Contract Letter.rdl';

    dataset
    {

        dataitem("Employee Contract Details"; "Employee Contract Details")
        {

            DataItemTableView = WHERE("Contract Status" = CONST(Active));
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
            dataitem(Employee; Employee)
            {
                DataItemLink = "No." = FIELD("Employee No");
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
                column(GratuityAmount; GratuityAmount)
                {
                }
                column(FullName_Employee; Employee."Full Name")
                {
                }
                column(No_Employee; Employee."No.")
                {
                }
                column(NoticePeriod_Employee; Employee."Notice Period")
                {
                }
                column(EffectFrom; EffectFrom)
                {
                }
                column(ClearanceDate; ClearanceDate)
                {
                }
            }

            trigger OnAfterGetRecord()
            begin

                EffectFrom := CalcDate(Employee."Notice Period", "Employee Contract Details"."Contract End Date");
                ClearanceDate := CalcDate('-7D', "Employee Contract Details"."Contract End Date");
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
        CompanyInformation.Get;
        CompanyInformation.CalcFields(Picture);
    end;

    var
        CompanyInformation: Record "Company Information";
        PeriodYear: Integer;
        GratuityAmount: Decimal;
        PayrollPeriods: Record "Payroll Periods";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        EffectFrom: Date;
        ClearanceDate: Date;
}

