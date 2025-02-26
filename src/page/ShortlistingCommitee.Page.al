page 52203835 "Shortlisting Commitee"
{
    CardPageID = "Shortlisting Committee Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "ShortListing Committee";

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
                field("Requisition No"; Rec."Requisition No")
                {
                    Applicationarea = all;
                }
                field("Job Code"; Rec."Job Code")
                {
                    Applicationarea = all;
                }
                field("Job Description"; Rec."Job Description")
                {
                    Applicationarea = all;
                }
                field("Requisition Purpose"; Rec."Requisition Purpose")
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

