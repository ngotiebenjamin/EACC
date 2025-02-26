report 52203534 "Overtime Summary Template"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Overtime Summary Template.rdl';

    dataset
    {
        dataitem("Employee Overtime Application"; "Employee Overtime Application")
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
            column(No_EmployeeOvertimeApplication; "Employee Overtime Application"."No.")
            {
            }
            column(EmployeeNo_EmployeeOvertimeApplication; "Employee Overtime Application"."Employee No")
            {
            }
            column(EmployeeName_EmployeeOvertimeApplication; "Employee Overtime Application"."Employee Name")
            {
            }
            column(GlobalDimension1Code_EmployeeOvertimeApplication; "Employee Overtime Application"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_EmployeeOvertimeApplication; "Employee Overtime Application"."Global Dimension 2 Code")
            {
            }
            column(HoursWorked_EmployeeOvertimeApplication; "Employee Overtime Application"."Hours Worked")
            {
            }
            column(JobTitle; JobTitle)
            {
            }
            dataitem("Overtime Lines"; "Overtime Lines")
            {
                DataItemLinkReference = "Employee Overtime Application";
                DataItemLink = "Application No" = FIELD("No."),"Employee No"=field("Employee No");
                column(ApplicationNo_OvertimeLines; "Overtime Lines"."Application No")
                {
                }
                column(EmployeeNo_OvertimeLines; "Overtime Lines"."Employee No")
                {
                }
                column(Date_OvertimeLines; "Overtime Lines".Date)
                {
                }
                column(StartTime_OvertimeLines; "Overtime Lines"."Start Time")
                {
                }
                column(EndTime_OvertimeLines; "Overtime Lines"."End Time")
                {
                }
                column(HoursWorked_OvertimeLines; "Overtime Lines"."Hours Worked")
                {
                }
                column(WorkDone_OvertimeLines; "Overtime Lines"."Work Done")
                {
                }
                column(LineNo_OvertimeLines; "Overtime Lines"."Line No")
                {
                }
                trigger OnPreDataItem()
                begin
                    SetRange("Application No","Employee Overtime Application"."No.");
                end;
               
            }
            dataitem("Approval Entry"; "Approval Entry")
            {
                DataItemLinkReference = "Employee Overtime Application";
                DataItemLink = "Document No." = FIELD("No.");
                DataItemTableView = WHERE(Status = FILTER(Approved));
                column(ApproverName_ApprovalEntry; "Approval Entry"."Approver Name")
                {
                }
                column(LastDateTimeModified_ApprovalEntry; "Approval Entry"."Last Date-Time Modified")
                {
                }
                column(Status_ApprovalEntry; "Approval Entry".Status)
                {
                }
                column(Title; Title)
                {
                }
                column(EntryNo_ApprovalEntry; "Approval Entry"."Entry No.")
                {
                }
                column(ApprovalEntryDocument_No_;"Document No.")
                {

                }

                trigger OnAfterGetRecord()
                begin
                    Title := '';
                    if "Approval Entry"."Sequence No." = 1 then
                        Title := 'Line Manager';

                    if "Approval Entry"."Sequence No." = 2 then
                        Title := 'Overview';

                    if "Approval Entry"."Sequence No." = 3 then
                        Title := 'HR';
                end;
                 trigger OnPreDataItem()
                begin
                    SetRange("Document No.","Employee Overtime Application"."No.");
                end;
            }

            trigger OnAfterGetRecord()
            begin
                Employee.Get("Employee Overtime Application"."Employee No");
                JobTitle := Employee."Job Description";
            end;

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
        JobTitle: Text;
        Title: Text;
        Employee: Record Employee;
}

