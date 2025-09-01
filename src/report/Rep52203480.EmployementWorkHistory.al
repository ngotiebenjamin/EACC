report 52203480 "Employement Work History"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employement Work History.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
            PrintOnlyIfDetail = true;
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
            dataitem("Employee Work History"; "Employee Work History")
            {
                DataItemLink = "Employee No." = FIELD("No.");
                column(EmployeeNo_EmployeeWorkHistory; "Employee Work History"."Employee No.")
                {
                }
                column(LineNo_EmployeeWorkHistory; "Employee Work History"."Line No.")
                {
                }
                column(FromDate_EmployeeWorkHistory; "Employee Work History"."From Date")
                {
                }
                column(ToDate_EmployeeWorkHistory; "Employee Work History"."To Date")
                {
                }
                column(WorkDone_EmployeeWorkHistory; "Employee Work History"."Job Responsibility")
                {
                }
                column(InstitutionCompany_EmployeeWorkHistory; "Employee Work History"."Institution/Company")
                {
                }
                column(EmployeeStatus_EmployeeWorkHistory; "Employee Work History"."Employee Status")
                {
                }
                column(Comment_EmployeeWorkHistory; "Employee Work History".Comment)
                {
                }
                column(PositionHeld_EmployeeWorkHistory; "Employee Work History"."Position Held")
                {
                }
                column(KeyExperience_EmployeeWorkHistory; "Employee Work History"."Job Responsibility")
                {
                }
                column(SalaryonLeaving_EmployeeWorkHistory; "Employee Work History"."Salary on Leaving")
                {
                }
                column(ReasonForLeaving_EmployeeWorkHistory; "Employee Work History"."Reason For Leaving")
                {
                }
                column(Comments_EmployeeWorkHistory; "Employee Work History".Comments)
                {
                }
                column(Years; Years)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    if "Employee Work History"."To Date" <> 0D then
                        Years := HRDates.DetermineAge("Employee Work History"."From Date", "Employee Work History"."To Date");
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
        Years: Text;
        HRDates: Codeunit "HR Dates";
}

