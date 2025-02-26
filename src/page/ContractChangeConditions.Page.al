page 52203487 "Contract Change Conditions"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Contract Change Conditions";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field("Condition"; rec.Condition)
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

