page 52203786 "PIP Appraisee List"
{
    CardPageID = "PIP Appraisal Card";
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Appraisal Header";
    SourceTableView = WHERE("EY Appraisal Status" = CONST("Appraisee Level"),
                            "New Employee" = CONST(false),
                            "Is Short Term" = CONST(false),
                            "Is Perfomance Improvement" = CONST(true));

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
                field("Is Perfomance Improvement"; Rec."Is Perfomance Improvement")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }

    var
        UserSetup: Record "User Setup";
}

