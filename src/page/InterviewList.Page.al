page 52203644 "Interview List"
{
    CardPageID = "Interview Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Job Interview";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Interview No"; Rec."Interview No")
                {
                    Applicationarea = all;
                }
                field("Interview Venue"; Rec."Interview Venue")
                {
                    Applicationarea = all;
                }
                field("Start Date";Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("To Date";Rec."End Date")
                {
                    Applicationarea = all;
                }
                field("Requisition No"; Rec."Requisition No")
                {
                    Applicationarea = all;
                }
                field("Interview Date"; Rec."Interview Date")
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

