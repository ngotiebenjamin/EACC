page 52203688 "Leave Reimbursement List"
{
    CardPageID = "Leave Reimbursement card";
    Editable = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "leave Application";
    SourceTableView = WHERE("Leave Status" = FILTER(Open | Submitted),
                            "Nature of Application" = CONST("Leave Reimbursement"));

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
                field("Days To Reimburse"; Rec."Days To Reimburse")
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
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin

        UserSetup.Get(UserId);
        /*IF NOT UserSetup."Is HR Admin" THEN BEGIN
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

