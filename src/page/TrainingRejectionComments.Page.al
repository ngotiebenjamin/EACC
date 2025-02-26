page 52203888 "Training Rejection Comments"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Training Rejection Comments";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Application No"; Rec."Application No")
                {
                    Applicationarea = all;
                }
                field("Entry No"; Rec."Entry No")
                {
                    Applicationarea = all;
                }
                field("Rejection Comment"; Rec."Rejection Comment")
                {
                    Applicationarea = all;
                }
                field("Source"; Rec.Source)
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

