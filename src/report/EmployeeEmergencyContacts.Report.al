report 52203453 "Employee Emergency Contacts"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employee Emergency Contacts.rdlc';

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
            dataitem("Employee Emergency Contacts"; "Employee Emergency Contacts")
            {
                DataItemLink = "Employee No." = FIELD("No.");
                column(LineNo_EmployeeEmergencyContacts; "Employee Emergency Contacts"."Line No")
                {
                }
                column(EmployeeNo_EmployeeEmergencyContacts; "Employee Emergency Contacts"."Employee No.")
                {
                }
                column(FullName_EmployeeEmergencyContacts; "Employee Emergency Contacts"."Full Name")
                {
                }
                column(Relationship_EmployeeEmergencyContacts; "Employee Emergency Contacts".Relationship)
                {
                }
                column(PhoneNo_EmployeeEmergencyContacts; "Employee Emergency Contacts"."Phone No.")
                {
                }
                column(EmailAddress_EmployeeEmergencyContacts; "Employee Emergency Contacts"."Email Address")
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

