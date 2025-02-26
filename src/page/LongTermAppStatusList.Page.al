page 52203702 "Long Term App. Status List"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Appraisal Header";
    SourceTableView = WHERE("Is Long Term" = CONST(true));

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
                field("Supervisor No"; Rec."Supervisor No")
                {
                    Applicationarea = all;
                }
                field("Overview Manager Name"; Rec."Overview Manager Name")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("MY Appraisal Status"; Rec."MY Appraisal Status")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 3 Code"; Rec."Global Dimension 3 Code")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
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
        Rec.CalcFields("Employee Status");
        rec.SetRange("Employee Status", "Employee Status"::Active);
    end;
}

