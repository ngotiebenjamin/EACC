page 52203638 "Induction Schedule List"
{
    CardPageID = "Induction Schedule Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Induction Schedule Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; Rec.No)
                {
                    Applicationarea = all;
                }
                field("Schedule Start Date"; Rec."Schedule Start Date")
                {
                    Applicationarea = all;
                }
                field("Schedule End Date"; Rec."Schedule End Date")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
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

