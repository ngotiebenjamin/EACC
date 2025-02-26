page 52203466 "Casess Category"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Cases Category";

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
                field("Category Desription"; Rec."Category Desription")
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

