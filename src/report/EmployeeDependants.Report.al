report 52203449 "Employee Dependants"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employee Dependants.rdl';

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
            column(Age_Employee; Employee.Age)
            {
            }
            column(Location_Employee; Employee."Global Dimension 5 Code")
            {
            }
            column(GenderEmployee;Gender)
            {

            }
            dataitem("Employee Dependants"; "Employee Depandants")
            {
                DataItemLink = "Employee No." = FIELD("No.");
                column(LineNo_EmployeeDependants; "Employee Dependants"."Line No.")
                {
                }
                column(EmployeeNo_EmployeeDependants; "Employee Dependants"."Employee No.")
                {
                }
                column(FullName_EmployeeDependants; "Employee Dependants"."Full Name")
                {
                }
                column(IDBirthCertificateNo_EmployeeDependants; "Employee Dependants"."ID/Birth Certificate No.")
                {
                }
                column(DateofBirth_EmployeeDependants; "Employee Dependants"."Date of Birth")
                {
                }
                column(Age_EmployeeDependants; "Employee Dependants".Age)
                {
                }
                column(Relationship_EmployeeDependants; "Employee Dependants".Relationship)
                {
                }
                column(Gender_EmployeeDependants; "Employee Dependants".Gender)
                {
                }
                column(EmploymentDate_EmployeeDependants; "Employee Dependants"."Employment Date")
                {
                }
                column(Ward;Ward)
                {

                }

                trigger OnAfterGetRecord()
                begin
                    CalcFields("Employment Date");
                    if "Employee Dependants"."Date of Birth" <> 0D then begin
                        "Employee Dependants".Age := HRDates.DetermineAge("Employee Dependants"."Date of Birth", Today);
                        "Employee Dependants".Modify(true);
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

