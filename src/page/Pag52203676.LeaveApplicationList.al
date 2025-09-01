page 52203676 "Leave Application List"
{
    CardPageID = "Leave Application Header";
    Editable = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "leave Application";
    // SourceTableView = WHERE("Leave Status" = FILTER(Open | Submitted),
    //                         "Nature of Application" = CONST("Leave Appliction"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Reference No."; Rec."Reference No.")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Application No"; Rec."Application No")
                {
                    Applicationarea = all;
                }
                field("Days Applied"; Rec."Days Applied")
                {
                    Applicationarea = all;
                }
                field("Application Date"; Rec."Application Date")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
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
                field("Leave Code"; Rec."Leave Code")
                {
                    Applicationarea = all;
                }
                field("Supervisor Code"; Rec."Supervisor Code")
                {
                    Applicationarea = all;
                }
                field("Supervisor Name"; Rec."Supervisor Name")
                {
                    Applicationarea = all;
                }
                field("Remaining Days"; Rec."Balance After")
                {
                    Applicationarea = all;
                }
                field("Return Date"; Rec."Return Date")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(DeleteEntries)
            {
                Caption = 'Delete Entries';
                trigger OnAction()
                var
                    LeaveApplication: Record "leave Application";
                begin
                    LeaveApplication.Reset();
                    if LeaveApplication.FindSet() then begin
                        LeaveApplication.DeleteAll();
                    end;
                end;
            }
        }

    }

    trigger OnOpenPage()
    begin


        /*UserSetup.GET(USERID);
        IF NOT UserSetup."Is HR Admin" THEN BEGIN
          FILTERGROUP(2);
          SETRANGE("Employee No",UserSetup."Employee No.");
          FILTERGROUP(0);
        END;
        */

        LeaveCalendar.Reset();
        LeaveCalendar.SetRange("Current Leave Calendar", true);
        LeaveCalendar.findfirst();
        if IanSoftFactory.IanIsWebServiceUser(UserId) then
            Rec.SetRange("Leave Calender Code", LeaveCalendar."Calendar Code");

    end;

    var
        Employee: Record Employee;
        UserSetup: Record "User Setup";
        "--Philip": Integer;
        LeaveCalendar: Record "Leave Calendar";
        IanSoftFactory: Codeunit IanSoftFactory;
}

