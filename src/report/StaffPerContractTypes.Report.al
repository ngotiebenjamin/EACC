report 52203581 "Staff Per Contract Types"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Staff Per Contract Types.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = WHERE("Employee Status" = FILTER(Active | "Pending Final Payment"));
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
            column(EmplymtContractCode_Employee; Employee."Emplymt. Contract Code")
            {
            }
            column(ContractStartDate_Employee; Employee."Contract Start Date")
            {
            }
            column(ContractEndDate_Employee; Employee."Contract End Date")
            {
            }
            column(Gender_Employee; Employee.Gender)
            {
            }
            column(GlobalDimension5Code_Employee; Employee."Global Dimension 5 Code")
            {
            }
            column(GlobalDimension2Code_Employee; Employee."Global Dimension 2 Code")
            {
            }
            dataitem("Employee Contract Details"; "Employee Contract Details")
            {
                DataItemLink = "Employee No" = FIELD("No.");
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
                column(GrantDetails; GrantDetails)
                {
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
            }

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

    var
        CompanyInformation: Record "Company Information";
        PeriodYear: Integer;
        GratuityAmount: Decimal;
        PayrollPeriods: Record "Payroll Periods";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        GrantDetails: Text;
        EmployeeDonorsVar: Record "Employee Donors";
}

