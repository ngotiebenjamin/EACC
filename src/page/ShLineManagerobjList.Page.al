page 52203830 "Sh Line Manager obj. List"
{
    CardPageID = "Sh Appraisal Card";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Appraisal Header";
    SourceTableView = WHERE("Goal Setting Status" = CONST("Supervisor Level"),
                            "New Employee" = CONST(false),
                            "Is Short Term" = CONST(true),
                            "Is Perfomance Improvement" = CONST(false));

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
                field("Appraisal Start Date"; Rec."Appraisal Start Date")
                {
                    Applicationarea = all;
                }
                field("Appraisal End Date"; Rec."Appraisal End Date")
                {
                    Applicationarea = all;
                }
                field("Supervisor No"; Rec."Supervisor No")
                {
                    Applicationarea = all;
                }
                field("Objective Submission"; Rec."Objective Submition")
                {
                    Caption = 'Objective Submission';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        // UserSetup.GET(USERID);
        // IF NOT UserSetup."Is HR Admin" THEN BEGIN
        //  FILTERGROUP(2);
        //  SETRANGE("Supervisor User Id",USERID);
        //  FILTERGROUP(0);
        // END;
    end;

    var
        UserSetup: Record "User Setup";
}

