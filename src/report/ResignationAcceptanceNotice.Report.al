report 52203575 "Resignation Acceptance Notice"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Resignation Acceptance Notice.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "No.";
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
            column(FullName_Employee; Employee."Full Name")
            {
            }
            column(JobDescription_Employee; Employee."Job Description")
            {
            }
            column(EmploymentDate_Employee; Employee."Employment Date")
            {
            }
            column(DateofLeaving_Employee; Employee."Date of Leaving")
            {
            }
            dataitem("Employee Exit"; "Employee Exit")
            {
                DataItemLink = "Employee No" = FIELD("No.");
                column(ExitNo_EmployeeExit; "Employee Exit"."Exit No")
                {
                }
                column(EmployeeNo_EmployeeExit; "Employee Exit"."Employee No")
                {
                }
                column(EmployeeName_EmployeeExit; "Employee Exit"."Employee Name")
                {
                }
                column(DateofExit_EmployeeExit; "Employee Exit"."Date of Exit")
                {
                }
                column(ReasonForExit_EmployeeExit; "Employee Exit"."Reason For Exit")
                {
                }
                column(ExpiryofNotice_EmployeeExit; "Employee Exit"."Expiry of Notice")
                {
                }
                column(NoticePeriod_EmployeeExit; "Employee Exit"."Notice Period")
                {
                }
                column(Gratuity_EmployeeExit; "Employee Exit".Gratuity)
                {
                }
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
}

