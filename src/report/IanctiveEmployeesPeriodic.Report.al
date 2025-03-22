report 52204421 "Ianctive Employees (Periodic)"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Ianctive Employees (Periodic).rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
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
            column(ReportFilters; ReportFilters)
            {
            }
            column(Grade_Employee; Employee.Grade)
            {
            }
            column(Pointer_Employee; Employee.Pointer)
            {
            }
            column(GlobalDimension2Code_Employee; Employee."Global Dimension 2 Code")
            {
            }
            column(ContractStartDate_Employee; Employee."Contract Start Date")
            {
            }
            column(ContractEndDate_Employee; Employee."Contract End Date")
            {
            }
            column(CostCenterCode_Employee; Employee."Cost Center Code")
            {
            }
            column(PayrollScale_Employee; Employee."Payroll Scale")
            {
            }
            column(JobDescription_Employee; Employee."Job Description")
            {
            }
            column(Gender_Employee; Employee.Gender)
            {
            }
            column(Supervisor; Supervisor)
            {
            }
            column(TypeofEmployee_Employee; Employee."Type of Employee")
            {
            }
            column(EmployeeCategory_Employee; Employee."Employee Category")
            {
            }
            column(EmplymtContractCode_Employee; Employee."Emplymt. Contract Code")
            {
            }

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get();
                CompanyInformation.CalcFields(Picture);

                if StartDate = 0D then
                    Error('Start date must have a value');

                if EndDate = 0D then
                    Error('End date must have a value');

                Employee.SetRange("Date of Leaving", StartDate, EndDate);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Start Date"; StartDate)
                {
                    ApplicationArea = all;
                    ToolTip = 'Start Date';
                    Caption = 'Start Date';
                }
                field("End Date"; EndDate)
                {
                    ApplicationArea = all;
                    ToolTip = 'End Date';
                    Caption = 'End Date';

                    trigger OnValidate()
                    begin
                        if EndDate <> 0D then begin
                            if StartDate = 0D then
                                Error('Start date must have a value');
                            if EndDate < StartDate then
                                Error('End date cannot be less than start date');
                        end;
                    end;
                }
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
        ReportFilters: Text;
        Supervisor: Text;
}

