page 52203614 "HR Non Working Days & Dates"
{
    Caption = 'HR Non Working Dates';
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Non Working Days & Dates";

    layout
    {
        area(content)
        {
            repeater(Control1102755000)
            {
                ShowCaption = false;
                field(Date; Rec.Date)
                {
                    ApplicationArea = all;
                }
                field(Reason; Rec.Reason)
                {
                    ApplicationArea = all;
                }
                field(Recurring; Rec.Recurring)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }

    var
        DayOfWeek_Visible: Boolean;
        DateVisible: Boolean;
        HRCalendar: Record "Leave Calendar";
        ReasonVisible: Boolean;
}

