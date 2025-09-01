table 52203640 "Non Working Days & Dates"
{

    fields
    {
        field(1; Date; Date)
        {

            trigger OnValidate()
            begin
                if not Confirm('Adding an holiday will modify approved leaves and post reimbursments for affected leaves') then begin
                    Date := 0D;
                    exit;
                end;

                if ModifyLeaveApplications.IanCheckIfDayIsAWeekend(Date) then
                    Error('You cannot add a weekend as an holiday');

                LeaveCalendar.Reset();
                LeaveCalendar.SetRange("Current Leave Calendar", true);
                if LeaveCalendar.FindFirst() then
                    ModifyLeaveApplications.IanCheckApprovedLeaveApplication(Date, LeaveCalendar."Calendar Code");
            end;
        }
        field(2; Reason; Text[100])
        {
        }
        field(3; Recurring; Boolean)
        {
        }
    }

    keys
    {
        key(Key1; Date)
        {
        }
    }

    fieldgroups
    {
    }

    var
        ModifyLeaveApplications: Codeunit "Modify Leave Applications";
        LeaveCalendar: Record "Leave Calendar";
}

