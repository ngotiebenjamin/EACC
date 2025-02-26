page 52203484 "Competence Categories"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Competence Categories";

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
                field(Category; Rec.Category)
                {
                    Applicationarea = all;
                }
                field("Maximum Weigth"; Rec."Maximum Weigth")
                {
                    Applicationarea = all;
                }
                field("Staff Category"; Rec."Staff Category")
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

