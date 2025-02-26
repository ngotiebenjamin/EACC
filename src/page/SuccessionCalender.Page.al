page 52203861 "Succession Calender"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Succession Calender";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Calender Code"; Rec."Calender Code")
                {
                    Applicationarea = all;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    Applicationarea = all;
                }
                field("Current Period"; Rec."Current Period")
                {
                    Applicationarea = all;
                }
                field("Closed"; Rec.Closed)
                {
                    Applicationarea = all;
                }
                field("Opened by"; Rec."Opened by")
                {
                    Applicationarea = all;
                }
                field("Opened On"; Rec."Opened On")
                {
                    Applicationarea = all;
                }
                field("Closed On"; Rec."Closed On")
                {
                    Applicationarea = all;
                }
                field("Closed By"; Rec."Closed By")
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

