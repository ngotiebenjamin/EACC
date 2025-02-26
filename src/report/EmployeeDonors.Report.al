report 52203451 "Employee Donors"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employee Donors.rdlc';

    dataset
    {
        dataitem("Donor List"; "Donor List")
        {
            column(DonorCode_DonorList; "Donor List"."Donor Code")
            {
            }
            column(DonorName_DonorList; "Donor List"."Donor Name")
            {
            }
            column(Status_DonorList; "Donor List".Status)
            {
            }
            column(GrantStartDate_DonorList; "Donor List"."Grant Start Date")
            {
            }
            column(GrantEndDate_DonorList; "Donor List"."Grant End Date")
            {
            }
            dataitem("Employee Donors"; "Employee Donors")
            {
                DataItemLink = "Donor Code" = FIELD("Donor Code");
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
                column(ContractLineNo_EmployeeDonors; "Employee Donors"."Contract Line No")
                {
                }
                column(ContractCode_EmployeeDonors; "Employee Donors"."Contract Code")
                {
                }
                column(GrantStartDate_EmployeeDonors; "Employee Donors"."Grant Start Date")
                {
                }
                column(GrantEndDate_EmployeeDonors; "Employee Donors"."Grant End Date")
                {
                }
                column(EmployeeName; EmployeeName)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    EmployeeName := '';
                    if Employee.Get("Employee Donors"."Employee No") then
                        EmployeeName := Employee."Full Name";
                end;

                trigger OnPreDataItem()
                begin
                    CompanyInformation.Get;
                    CompanyInformation.CalcFields(Picture);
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
        EmployeeName: Text;
        Employee: Record Employee;
}

