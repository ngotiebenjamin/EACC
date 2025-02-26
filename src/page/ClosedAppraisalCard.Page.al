page 52203476 "Closed Appraisal Card"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Appraisal Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = false;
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
                field("Function/Team"; Rec."Function/Team")
                {
                    Applicationarea = all;
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                    Applicationarea = all;
                }
                field("Goal Setting Start Date"; Rec."Goal Setting Start Date")
                {
                    Applicationarea = all;
                }
                field("Goal Setting End Date"; Rec."Goal Setting End Date")
                {
                    Applicationarea = all;
                }
                field("Goal Setting Status"; Rec."Goal Setting Status")
                {
                    Applicationarea = all;
                }
                field("Appraisal Start Date"; Rec."Appraisal Start Date")
                {
                    Applicationarea = all;
                }
                field("Created By"; Rec."Created By")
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
                field("Supervisor No"; Rec."Supervisor No")
                {
                    Applicationarea = all;
                }
            }
            part(Control14; "EY Supervisor List-P")
            {
                SubPageLink = "Appraisal No" = FIELD("Appraisal No"),
                              "Employee No" = FIELD("Employee No");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
        }
    }
}

