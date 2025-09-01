page 52203755 "p9 Years"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "P9 Years";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Period Year"; Rec."Period Year")
                {
                    Applicationarea = all;
                }
                field("Tax Table"; Rec."Tax Table")
                {
                    Applicationarea = all;
                    TableRelation = "Bracket Table"."Table Code";
                }
            }
        }
    }

    actions
    {
    }
}

