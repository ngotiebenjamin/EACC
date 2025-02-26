page 52203728 "New Contract Conditions"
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
                field(Condition; Rec.Condition)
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

