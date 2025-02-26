page 52203440 "Appraisal KPIS"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "KRA KPI List";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("KPI Code"; Rec."KPI Code")
                {
                    Applicationarea = all;
                }
                field(Description; Rec.Description)
                {
                    Applicationarea = all;
                }
                field(Weight; Rec.Weight)
                {
                    Applicationarea = all;
                }
                field("Created By"; Rec."Created By")
                {
                    Applicationarea = all;
                }
                field("Created On"; Rec."Created On")
                {
                    Applicationarea = all;
                }
                field("Last Updated By"; Rec."Last Updated By")
                {
                    Applicationarea = all;
                }
                field("Last Updated On"; Rec."Last Updated On")
                {
                    Applicationarea = all;
                }
                field(Details; rec.Details)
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

