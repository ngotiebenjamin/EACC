page 52203891 "Training Types"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Training Types";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Type Code"; Rec."Type Code")
                {
                    Applicationarea = all;
                }
                field("Type Description"; Rec."Type Description")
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

