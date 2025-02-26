page 52203795 "Probation Status List"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Appraisal Header";
    SourceTableView = WHERE("New Employee" = CONST(true));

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
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                    Applicationarea = all;
                }
                field("Goal Setting Status"; Rec."Goal Setting Status")
                {
                    Applicationarea = all;
                }
                field("Appraisal Status"; Rec."EY Appraisal Status")
                {
                    Applicationarea = all;
                }
                field("Supervisor Name"; Rec."Supervisor Name")
                {
                    Applicationarea = all;
                }
                field("Overview Manager"; Rec."Overview Manager")
                {
                    Applicationarea = all;
                }
                field("Probation Recomended Action"; Rec."Probation Recomended Action")
                {
                    Applicationarea = all;
                }
                field("Overview Manager Name"; Rec."Overview Manager Name")
                {
                    Applicationarea = all;
                }
                field("Supervisor No"; Rec."Supervisor No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 3 Code"; Rec."Global Dimension 3 Code")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }
}

