page 52203625 "Imprest Purpose"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Imprest Purpose";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Purpose Code"; Rec."Purpose Code")
                {
                    Applicationarea = all;
                }
                field("Purpose Desscription"; Rec."Purpose Desscription")
                {
                    Applicationarea = all;
                }
                field("Requires Attachment"; Rec."Requires Attachment")
                {
                    Applicationarea = all;
                }
                field("New Employee"; Rec."New Employee")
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

