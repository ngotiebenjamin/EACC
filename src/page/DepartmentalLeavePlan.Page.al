page 52203499 "Departmental Leave Plan"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Leave Plan Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee Code."; Rec."Employee Code.")
                {
                    Applicationarea = all;
                }
                field("Leave Type Description"; Rec."Leave Type Description")
                {
                    Applicationarea = all;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    Applicationarea = all;
                }
                field("Days Planned"; Rec."Days Planned")
                {
                    Applicationarea = all;
                }
                field(Holidays; Rec.Holidays)
                {
                    Applicationarea = all;
                }
                field("Weekend Days"; Rec."Weekend Days")
                {
                    Applicationarea = all;
                }
                field(Days; Rec.Days)
                {
                    Applicationarea = all;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                }
                field("Leave Calender"; Rec."Leave Calender")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin

        if UserSetup.Get(UserId) then begin
            if not UserSetup."Is HR Admin" then
                Rec.SetRange("Global Dimension 1 Code", UserSetup."Head of Department");
        end else
            Error('Contact system admin to set up %1 in user setup', UserId);



        LeaveCalendar.Reset();
        LeaveCalendar.SetRange("Current Leave Calendar", true);
        if LeaveCalendar.FindFirst() then
            Rec.SetRange("Leave Calender", LeaveCalendar."Calendar Code");
    end;

    var
        UserSetup: Record "User Setup";
        LeaveCalendar: Record "Leave Calendar";
}

