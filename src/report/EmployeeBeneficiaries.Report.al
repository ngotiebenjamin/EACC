report 52203445 "Employee Beneficiaries"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employee Beneficiaries.rdlc';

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
            column(NHIFNumber_Employee; Employee."NHIF Number")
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
            column(Gender_Employee; Employee.Gender)
            {
            }
            dataitem("Employee Beneficiaries"; "Employee Beneficiaries")
            {
                DataItemLink = "Employee No." = FIELD("No.");
                column(No_EmployeeBeneficiaries; "Employee Beneficiaries"."No.")
                {
                }
                column(EmployeeNo_EmployeeBeneficiaries; "Employee Beneficiaries"."Employee No.")
                {
                }
                column(FullNames_EmployeeBeneficiaries; "Employee Beneficiaries"."Full Names")
                {
                }
                column(IDBirthCertificateNo_EmployeeBeneficiaries; "Employee Beneficiaries"."ID/Birth Certificate No.")
                {
                }
                column(DateofBirth_EmployeeBeneficiaries; "Employee Beneficiaries"."Date of Birth")
                {
                }
                column(PhoneNo_EmployeeBeneficiaries; "Employee Beneficiaries"."Phone No.")
                {
                }
                column(EmailAddress_EmployeeBeneficiaries; "Employee Beneficiaries"."Email Address")
                {
                }
                column(Entitlement_EmployeeBeneficiaries; "Employee Beneficiaries".Entitlement)
                {
                }
                column(Relationship_EmployeeBeneficiaries; "Employee Beneficiaries".Relationship)
                {
                }
                column(Gender_EmployeeBeneficiaries; "Employee Beneficiaries".Gender)
                {
                }
                column(Beneficiary_EmployeeBeneficiaries; "Employee Beneficiaries".Beneficiary)
                {
                }
                column(Percentage_EmployeeBeneficiaries; "Employee Beneficiaries".Percentage)
                {
                }
                column(Comments_EmployeeBeneficiaries; "Employee Beneficiaries".Comments)
                {
                }
                column(Age_EmployeeBeneficiaries; "Employee Beneficiaries".Age)
                {
                }
                column(Type_EmployeeBeneficiaries; "Employee Beneficiaries".Type)
                {
                }
                column(EmploymentDate_EmployeeBeneficiaries; "Employee Beneficiaries"."Employment Date")
                {
                }
                column(Grade_EmployeeBeneficiaries; "Employee Beneficiaries".Grade)
                {
                }
                column(EmployeeGender_EmployeeBeneficiaries; "Employee Beneficiaries"."Employee Gender")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if "Employee Beneficiaries"."Date of Birth" <> 0D then begin
                        "Employee Beneficiaries".Age := HRDates.DetermineAge("Employee Beneficiaries"."Date of Birth", Today);
                        "Employee Beneficiaries".Modify(true);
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

