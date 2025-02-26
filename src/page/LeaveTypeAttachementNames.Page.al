page 52203694 "Leave Type Attachement Names"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Leave Type Attachement Names";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Attachement Name"; Rec."Attachement Name")
                {
                    ApplicationArea = all;
                }
                field("Attachement Description"; Rec."Attachement Description")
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

