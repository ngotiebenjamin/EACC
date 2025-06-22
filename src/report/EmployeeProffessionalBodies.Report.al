report 52203469 "Employee Proffessional Bodies"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employee Proffessional Bodies.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
            PrintOnlyIfDetail = true;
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
            column(Start_Date; StartDate)
            {
            }
            column(End_Date; EndDate)
            {
            }
            column(DepartmentName_Employee; Employee."Department Name")
            {
            }
            column(JobDescription_Employee; Employee."Job Description")
            {
            }
            dataitem("Employee Proffesional Bodies"; "Employee Proffesional Bodies")
            {
                DataItemLink = "Employee No." = FIELD("No.");
                column(EmployeeNo_EmployeeProffesionalBodies; "Employee Proffesional Bodies"."Employee No.")
                {
                }
                column(LineNo_EmployeeProffesionalBodies; "Employee Proffesional Bodies"."Line No.")
                {
                }
                column(BodyCode_EmployeeProffesionalBodies; "Employee Proffesional Bodies"."Membership Body")
                {
                }
                column(FromDate_EmployeeProffesionalBodies; "Employee Proffesional Bodies"."From Date")
                {
                }
                column(ToDate_EmployeeProffesionalBodies; "Employee Proffesional Bodies"."To Date")
                {
                }
                column(Name_EmployeeProffesionalBodies; "Employee Proffesional Bodies".Name)
                {
                }
                column(EmployeeStatus_EmployeeProffesionalBodies; "Employee Proffesional Bodies"."Employee Status")
                {
                }
                column(Comment_EmployeeProffesionalBodies; "Employee Proffesional Bodies".Comment)
                {
                }
                column(MembershipNumber_EmployeeProffesionalBodies; "Employee Proffesional Bodies"."Membership No")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    // IF "Employee Dependants"."Date of Birth"<>0D THEN
                    //  BEGIN
                    //    "Employee Dependants".Age:=HRDates.DetermineAge("Employee Dependants"."Date of Birth",TODAY);
                    //    "Employee Dependants".MODIFY(TRUE);
                    //  END;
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
            area(content)
            {
            }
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
        StartDate: Date;
        EndDate: Date;
        HRDates: Codeunit "HR Dates";
}

