report 52203513 "Leave Plan Schedule"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Leave Plan Schedule.rdlc';

    dataset
    {
        dataitem("Leave Plan"; "Leave Plan")
        {
            RequestFilterFields = "Leave Calender Code";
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
            column(PlanNo_LeavePlan; "Leave Plan"."Plan No.")
            {
            }
            column(EmployeeNo_LeavePlan; "Leave Plan"."Employee No.")
            {
            }
            column(EmployeeName_LeavePlan; "Leave Plan"."Employee Name")
            {
            }
            column(GlobalDimension1Code_LeavePlan; "Leave Plan"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension1Name_LeavePlan; "Leave Plan"."Global Dimension 1 Name")
            {
            }
            column(GlobalDimension2Code_LeavePlan; "Leave Plan"."Global Dimension 2 Code")
            {
            }
            column(GlobalDimension2Name_LeavePlan; "Leave Plan"."Global Dimension 2 Name")
            {
            }
            column(LeaveCalenderCode_LeavePlan; "Leave Plan"."Leave Calender Code")
            {
            }
            column(LeaveCalendarDescription_LeavePlan; "Leave Plan"."Leave Calendar Description")
            {
            }
            column(LeaveCalendarStartDate_LeavePlan; "Leave Plan"."Leave Calendar Start Date")
            {
            }
            column(LeaveCalendarEndDate_LeavePlan; "Leave Plan"."Leave Calendar End Date")
            {
            }
            column(CreatedBy_LeavePlan; "Leave Plan"."Created By")
            {
            }
            column(CreatedOn_LeavePlan; "Leave Plan"."Created On")
            {
            }
            column(Status_LeavePlan; "Leave Plan".Status)
            {
            }
            column(NoSeries_LeavePlan; "Leave Plan"."No. Series")
            {
            }
            column(LineManager_LeavePlan; "Leave Plan"."Supervisor One")
            {
            }
            column(OverviewManager_LeavePlan; "Leave Plan"."Supervisor Two")
            {
            }
            column(GrantApprover_LeavePlan; "Leave Plan"."Grant Approver")
            {
            }
            dataitem("Leave Plan Lines"; "Leave Plan Lines")
            {
                DataItemLink = "Plan No." = FIELD("Plan No."), "Employee Code." = FIELD("Employee No.");
                column(PlanNo_LeavePlanLines; "Leave Plan Lines"."Plan No.")
                {
                }
                column(EmployeeCode_LeavePlanLines; "Leave Plan Lines"."Employee Code.")
                {
                }
                column(LeaveCode_LeavePlanLines; "Leave Plan Lines"."Leave Code")
                {
                }
                column(LeaveTypeDescription_LeavePlanLines; "Leave Plan Lines"."Leave Type Description")
                {
                }
                column(LeaveBalance_LeavePlanLines; "Leave Plan Lines"."Leave Balance")
                {
                }
                column(StartDate_LeavePlanLines; "Leave Plan Lines"."Start Date")
                {
                }
                column(EndDate_LeavePlanLines; "Leave Plan Lines"."End Date")
                {
                }
                column(DaysPlanned_LeavePlanLines; "Leave Plan Lines"."Days Planned")
                {
                }
                column(Holidays_LeavePlanLines; "Leave Plan Lines".Holidays)
                {
                }
                column(WeekendDays_LeavePlanLines; "Leave Plan Lines"."Weekend Days")
                {
                }
                column(TotalNoOfDays_LeavePlanLines; "Leave Plan Lines"."Total No Of Days")
                {
                }
                column(Days_LeavePlanLines; "Leave Plan Lines".Days)
                {
                }
                column(LineNo_LeavePlanLines; "Leave Plan Lines"."Line No")
                {
                }
                column(GlobalDimension1Code_LeavePlanLines; "Leave Plan Lines"."Global Dimension 1 Code")
                {
                }
                column(LeaveCalender_LeavePlanLines; "Leave Plan Lines"."Leave Calender")
                {
                }
                column(Status_LeavePlanLines; "Leave Plan Lines".Status)
                {
                }
                column(EmployeeName_LeavePlanLines; "Leave Plan Lines"."Employee Name")
                {
                }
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
}

