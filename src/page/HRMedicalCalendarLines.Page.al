page 52203609 "HR Medical Calendar Lines"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Leave Calendar Lines";

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                Editable = true;
                ShowCaption = false;
                field(Date; Rec.Date)
                {
                    Applicationarea = all;
                }
                field(Day; Rec.Day)
                {
                    Applicationarea = all;
                }
                field("Non Working"; Rec."Non Working")
                {
                    Applicationarea = all;
                }
                field(Reason; Rec.Reason)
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

