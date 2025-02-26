report 52203508 "Leave Adjustment Report"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Leave Adjustment Report.rdlc';

    dataset
    {
        dataitem("Leave Adjustment Header"; "Leave Adjustment Header")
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
            column(LeaveAdjustmentsNo_LeaveAdjustmentHeader; "Leave Adjustment Header"."Leave Adjustments No.")
            {
            }
            column(Status_LeaveAdjustmentHeader; "Leave Adjustment Header".Status)
            {
            }
            column(Type_LeaveAdjustmentHeader; "Leave Adjustment Header".Type)
            {
            }
            column(Description_LeaveAdjustmentHeader; "Leave Adjustment Header".Description)
            {
            }
            column(LeaveType_LeaveAdjustmentHeader; "Leave Adjustment Header"."Leave Type")
            {
            }
            column(LeaveTypeName_LeaveAdjustmentHeader; "Leave Adjustment Header"."Leave Type Name")
            {
            }
            dataitem("Leave Adjustment Line"; "Leave Adjustment Line")
            {
                column(No_LeaveAdjustmentLine; "Leave Adjustment Line"."No.")
                {
                }
                column(EmployeeNo_LeaveAdjustmentLine; "Leave Adjustment Line"."Employee No.")
                {
                }
                column(ProcessedDate_LeaveAdjustmentLine; "Leave Adjustment Line"."Processed Date")
                {
                }
                column(EmployeeName_LeaveAdjustmentLine; "Leave Adjustment Line"."Employee Name")
                {
                }
                column(AdjustmentDays_LeaveAdjustmentLine; "Leave Adjustment Line"."Adjustment Days")
                {
                }
                column(Department; Department)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    Department := '';
                    if Employee.Get("Leave Adjustment Line"."Employee No.") then
                        Department := Employee."Department Name"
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
        Department: Code[50];
        Employee: Record Employee;
}

