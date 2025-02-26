page 52203731 "New Emp. Appraisal List"
{
    CardPageID = "New Emp. Appraisal Card";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Appraisal Header";
    SourceTableView = WHERE("New Emp. App. Status" = CONST("Appraisee Level"),
                            "New Employee" = CONST(true));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Appraisal No"; Rec."Appraisal No")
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
                field("Level/Grade"; Rec."Level/Grade")
                {
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Applicationarea = all;
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                    Applicationarea = all;
                }
                field("Supervisor User Id"; Rec."Supervisor User Id")
                {
                    Applicationarea = all;
                }
                field("Employee User Id"; Rec."Employee User Id")
                {
                    Applicationarea = all;
                }
                field("Hr UserId"; Rec."Hr UserId")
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
        UserSetup: Record "User Setup";
}

