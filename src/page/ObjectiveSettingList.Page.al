page 52203744 "Objective Setting  List"
{
    Caption ='Target Setting List';
    CardPageID = "Appraisal Card";
    DeleteAllowed = true;
    InsertAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Appraisal Header";
    SourceTableView = WHERE("Goal Setting Status" = CONST(New),
                            "New Employee" = CONST(false),
                            "Is Short Term" = CONST(false),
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
                field("Goal Setting Status"; Rec."Goal Setting Status")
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
        // UserSetup.GET(USERID);
        // IF NOT UserSetup."Is HR Admin" THEN BEGIN
        //  FILTERGROUP(2);
        //  SETRANGE("Employee No",UserSetup."Employee No.");
        //  FILTERGROUP(0);
        // END;

        // Rec.CalcFields("Employee Status");
        // Rec.SetRange("Employee Status", "Employee Status"::Active);
    end;

    var
        UserSetup: Record "User Setup";
}

