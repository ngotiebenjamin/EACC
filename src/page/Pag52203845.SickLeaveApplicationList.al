page 52203845 "Sick Leave Application List"
{
    CardPageID = "Sick Leave Application Card";
    Editable = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "leave Application";
    SourceTableView = WHERE("Leave Status" = FILTER(Open | Submitted),
                            "Nature of Application" = CONST("Leave Appliction"),
                            "Leave Code" = CONST('SCK'));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
            }
        }
    }

    actions
    {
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

    end;

    var
        Employee: Record Employee;
        UserSetup: Record "User Setup";
        "--Philip": Integer;
}

