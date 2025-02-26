report 52203533 "Overtime Report"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Overtime Report.rdl';

    dataset
    {
        dataitem("Employee Overtime Application"; "Employee Overtime Application")
        {
           DataItemTableView = WHERE(Status = FILTER(<> Open));
            RequestFilterFields = "Employee No", Status, "Created on";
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
            column(Status_EmployeeOvertimeApplication; "Employee Overtime Application".Status)
            {
            }
            column(HoursWorked_EmployeeOvertimeApplication; "Employee Overtime Application"."Hours Worked")
            {
            }
            column(Createdon_EmployeeOvertimeApplication; "Employee Overtime Application"."Created on")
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
            column(JobTitle; JobTitle)
            {
            }
            column(AppliedFilters; AppliedFilters)
            {
            }
            column(Department; Department)
            {
            }
            column(Amount; Amount)
            {
            }

            trigger OnAfterGetRecord()
            begin
                JobTitle := '';
                if Employee.Get("Employee Overtime Application"."Employee No") then begin
                    JobTitle := Employee."Job Description";
                    Department := Employee."Department Name";
                end;
                "Employee Overtime Application".CalcFields("Employee Overtime Application"."Hours Worked");
                if PayrollSalaryCard.Get("Employee Overtime Application"."Employee No") then
                    Amount := Round(PayrollSalaryCard."Basic Pay" / 22 * "Employee Overtime Application"."Hours Worked");
            end;

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
                if Period <> 0D then
                    "Employee Overtime Application".SetRange("Created on", Period);
                AppliedFilters := "Employee Overtime Application".GetFilters;
                if AppliedFilters = '' then
                    AppliedFilters := 'None';
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(Period; Period)
                {
                    ApplicationArea = Basic;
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
        PeriodYear: Integer;
        GratuityAmount: Decimal;
        PayrollPeriods: Record "Payroll Periods";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        JobTitle: Text;
        AppliedFilters: Text;
        Employee: Record Employee;
        Department: Text;
        PayrollSalaryCard: Record "Payroll Salary Card";
        Amount: Decimal;
        Period: Date;
}

