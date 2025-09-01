page 52203879 "Training Category"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Training Category";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Category Code"; Rec."Category Code")
                {
                    Applicationarea = all;
                }
                field("Category Description"; Rec."Category Description")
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

