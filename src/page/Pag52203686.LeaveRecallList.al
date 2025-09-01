page 52203686 "Leave Recall List"
{
    CardPageID = "Leave Recall Card";
    Editable = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "leave Recall";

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
                field("Supervisor Code"; Rec."Supervisor Code")
                {
                    ApplicationArea = All;
                }
                field("Supervisor Name"; Rec."Supervisor Name")
                {
                    ApplicationArea = All;
                }
                field("Recall No"; Rec."Recall No")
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
                field("Leave No.To Recall"; Rec."Leave No.To Recall")
                {
                    Applicationarea = all;
                }
                field("User ID"; Rec."User ID")
                {
                    Applicationarea = all;
                }
                field("Days To Recall"; Rec."Days To Recall")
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
                    LeaveRecall: Record "leave Recall";
                begin
                    LeaveRecall.Reset();
                    if LeaveRecall.FindSet() then
                        LeaveRecall.DeleteAll();
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        /*UserSetup.GET(USERID);
        IF NOT UserSetup."Is Global Admin" THEN BEGIN
          FILTERGROUP(2);
          SETRANGE("Employee No",UserSetup."Employee No.");
          FILTERGROUP(0);
        END;*/

    end;

    var
        Employee: Record Employee;
        UserSetup: Record "User Setup";
        "--Philip": Integer;
}

