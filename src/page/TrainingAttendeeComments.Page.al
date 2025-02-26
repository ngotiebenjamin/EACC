page 52203876 "Training Attendee Comments"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Training Attendee Comments";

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
                field("Comment date"; Rec."Comment date")
                {
                    Applicationarea = all;
                }
                field("Created By"; Rec."Created By")
                {
                    Applicationarea = all;
                }
                field(Comments; rec.Comments)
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

