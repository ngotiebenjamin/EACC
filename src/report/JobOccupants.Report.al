report 52203505 "Job Occupants"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Job Occupants.rdlc';

    dataset
    {
        dataitem("HR Jobs"; "HR Jobs")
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
            column(JobID_HRJobs; "HR Jobs"."Job ID")
            {
            }
            column(Status_HRJobs; "HR Jobs".Status)
            {
            }
            column(PositionReportingto_HRJobs; "HR Jobs"."Position Reporting to")
            {
            }
            column(OccupiedPositions_HRJobs; "HR Jobs"."Occupied Positions")
            {
            }
            column(JobDescription_HRJobs; "HR Jobs"."Job Description")
            {
            }
            column(GlobalDimension1Code_HRJobs; "HR Jobs"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_HRJobs; "HR Jobs"."Global Dimension 2 Code")
            {
            }
            dataitem(Employee; Employee)
            {
                DataItemLink = "Job Title" = FIELD("Job ID");
                column(SupervisorName; SupervisorName)
                {
                }
                column(GrantDetails; GrantDetails)
                {
                }
                column(GlobalDimension1Code_Employee; Employee."Global Dimension 1 Code")
                {
                }
                column(GlobalDimension2Code_Employee; Employee."Global Dimension 2 Code")
                {
                }
                column(GlobalDimension4Code_Employee; Employee."Global Dimension 4 Code")
                {
                }
                column(GlobalDimension5Code_Employee; Employee."Global Dimension 5 Code")
                {
                }
                column(Grade_Employee; Employee.Grade)
                {
                }
                column(Pointer_Employee; Employee.Pointer)
                {
                }
                column(No_Employee; Employee."No.")
                {
                }
                column(FirstName_Employee; Employee."First Name")
                {
                }
                column(MiddleName_Employee; Employee."Middle Name")
                {
                }
                column(LastName_Employee; Employee."Last Name")
                {
                }
                column(Initials_Employee; Employee.Initials)
                {
                }
                column(JobTitle_Employee; Employee."Job Title")
                {
                }
                column(ManagerNo_Employee; Employee."Manager No.")
                {
                }
                column(EmploymentDate_Employee; Employee."Employment Date")
                {
                }
                column(FullName_Employee; Employee."Full Name")
                {
                }
                column(GlobalDimension3Code_Employee; Employee."Global Dimension 3 Code")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    GrantDetails := '';

                    SupervisorName := '';
                    if EmployeeVar.Get(Employee."Manager No.") then
                        SupervisorName := EmployeeVar."Full Name";

                    EmployeeContractDetails.Reset();
                    EmployeeContractDetails.SetRange("Employee No", Employee."No.");
                    EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
                    if EmployeeContractDetails.FindFirst() then begin
                        EmployeeDonorsVar.Reset();
                        EmployeeDonorsVar.SetRange("Contract Code", Employee."Emplymt. Contract Code");
                        EmployeeDonorsVar.SetRange("Contract Line No", EmployeeContractDetails."Line No");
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
        EmployeeDonorsVar: Record "Employee Donors";
        GrantDetails: Text;
        EmployeeContractDetails: Record "Employee Contract Details";
        EmployeeVar: Record Employee;
        SupervisorName: Text;
}

