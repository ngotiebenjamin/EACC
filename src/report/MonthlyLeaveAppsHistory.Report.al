report 52203524 "Monthly Leave Apps History"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Monthly Leave Apps History.rdlc';

    dataset
    {
        dataitem("leave Application"; "leave Application")
        {
            DataItemTableView = WHERE(Status = CONST(Approved), "Nature of Application" = CONST("Leave Appliction"));
            RequestFilterFields = Status, "Employee No", "Leave Code", "Leave Calender Code";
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
            column(AppliedFilters; AppliedFilters)
            {
            }
            column(MonthName; MonthName)
            {
            }
            column(EmployeeNo_leaveApplication; "leave Application"."Employee No")
            {
            }
            column(ApplicationNo_leaveApplication; "leave Application"."Application No")
            {
            }
            column(LeaveStatus_leaveApplication; "leave Application"."Leave Status")
            {
            }
            column(Comments_leaveApplication; "leave Application".Comments)
            {
            }
            column(Noseries_leaveApplication; "leave Application"."No. series")
            {
            }
            column(EmployeeName_leaveApplication; "leave Application"."Employee Name")
            {
            }
            column(GlobalDimension1Code_leaveApplication; "leave Application"."Global Dimension 1 Code")
            {
            }
            column(HospitalName_leaveApplication; "leave Application"."Hospital Name")
            {
            }
            column(DoctorsName_leaveApplication; "leave Application"."Doctor's Name")
            {
            }
            column(Attachment_leaveApplication; "leave Application".Attachment)
            {
            }
            column(SupervisorCode_leaveApplication; "leave Application"."Supervisor Code")
            {
            }
            column(SupervisorName_leaveApplication; "leave Application"."Supervisor Name")
            {
            }
            column(TotalNoofLeavesApplied_leaveApplication; "leave Application"."Total No. of Leaves Applied")
            {
            }
            column(DateFilter_leaveApplication; "leave Application"."Date Filter")
            {
            }
            column(Reliever_leaveApplication; "leave Application".Reliever)
            {
            }
            column(RelieverName_leaveApplication; "leave Application"."Reliever Name")
            {
            }
            column(Status_leaveApplication; "leave Application".Status)
            {
            }
            column(ApprovalLevel_leaveApplication; "leave Application"."Approval Level")
            {
            }
            column(ActionId_leaveApplication; "leave Application"."Action Id")
            {
            }
            column(CurrentLevel_leaveApplication; "leave Application"."Current Level")
            {
            }
            column(LeaveCode_leaveApplication; "leave Application"."Leave Code")
            {
            }
            column(DaysApplied_leaveApplication; "leave Application"."Days Applied")
            {
            }
            column(StartDate_leaveApplication; "leave Application"."Start Date")
            {
            }
            column(EndDate_leaveApplication; "leave Application"."End Date")
            {
            }
            column(ApplicationDate_leaveApplication; "leave Application"."Application Date")
            {
            }
            column(Leavebalance_leaveApplication; "leave Application"."Leave balance")
            {
            }
            column(UserID_leaveApplication; "leave Application"."User ID")
            {
            }
            column(HalfDayonStartDate_leaveApplication; "leave Application"."Half Day on Start Date")
            {
            }
            column(HalfDayonEndDate_leaveApplication; "leave Application"."Half Day on End Date")
            {
            }
            column(TotalNoOfDays_leaveApplication; "leave Application"."Total No Of Days")
            {
            }
            column(Holidays_leaveApplication; "leave Application".Holidays)
            {
            }
            column(WeekendDays_leaveApplication; "leave Application"."Weekend Days")
            {
            }
            column(Days_leaveApplication; "leave Application".Days)
            {
            }
            column(BalanceAfter_leaveApplication; "leave Application"."Balance After")
            {
            }
            column(ReturnDate_leaveApplication; "leave Application"."Return Date")
            {
            }
            column(ReportingDate_leaveApplication; "leave Application"."Reporting Date")
            {
            }
            column(CreatedBy_leaveApplication; "leave Application"."Created By")
            {
            }
            column(CreatedOn_leaveApplication; "leave Application"."Created On")
            {
            }
            column(ContactAddress_leaveApplication; "leave Application"."Contact Address")
            {
            }
            column(EmployeePhoneNo_leaveApplication; "leave Application"."Employee Phone No.")
            {
            }
            column(LeaveCalenderCode_leaveApplication; "leave Application"."Leave Calender Code")
            {
            }
            column(Posted_leaveApplication; "leave Application".Posted)
            {
            }
            column(ApprovalEntries_leaveApplication; "leave Application"."Approval Entries")
            {
            }
            column(GlobalDimension2Code_leaveApplication; "leave Application"."Global Dimension 2 Code")
            {
            }
            column(SystemEntry_leaveApplication; "leave Application"."System Entry")
            {
            }
            column(LeaveTypeDecription_leaveApplication; "leave Application"."Leave Type Decription")
            {
            }
            column(AppointmentDate_leaveApplication; "leave Application"."Appointment Date")
            {
            }
            column(PhoneNo_leaveApplication; "leave Application"."Phone No.")
            {
            }
            column(EMailAddress_leaveApplication; "leave Application"."E-Mail Address")
            {
            }
            column(Grade_leaveApplication; "leave Application".Grade)
            {
            }
            column(MonthNo; MonthNo)
            {
            }
            dataitem(EmployeeCopy; Employee)
            {
                DataItemLink = "No." = FIELD("Employee No");
                column(JobDescription_EmployeeCopy; EmployeeCopy."Job Description")
                {
                }
                column(DepartmentName_EmployeeCopy; EmployeeCopy."Department Name")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                MonthName := '';
                Date.Reset();
                Date.SetRange("Period Type", Date."Period Type"::Month);
                Date.SetRange("Period No.", Date2DMY("leave Application"."Start Date", 2));
                if Date.FindFirst() then begin
                    MonthName := Date."Period Name";
                    MonthNo := Date2DMY("leave Application"."Start Date", 2);
                end;
            end;

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
                AppliedFilters := "leave Application".GetFilters;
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
        AppliedFilters: Text;
        MonthName: Text;
        Date: Record Date;
        MonthNo: Integer;
}

