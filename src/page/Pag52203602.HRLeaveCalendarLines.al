page 52203602 "HR Leave Calendar Lines"
{
    PageType = listPart;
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
                    ApplicationArea = all;
                }
                field(Day; Rec.Day)
                {
                    ApplicationArea = all;
                }
                field(Holiday; Rec.Holiday)
                {
                    ApplicationArea = all;
                }
                field("Non Working"; Rec."Non Working")
                {
                    ApplicationArea = all;
                }
                field(Reason; Rec.Reason)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }
}

