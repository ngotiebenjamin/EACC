page 52203669 "Lab Items"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Lab Items";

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
                field("Item Description"; Rec."Item Description")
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

