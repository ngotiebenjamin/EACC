page 52203462 "Bank Branch Codes"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Kenya Bank Branches";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; rec.Code)
                {
                    Applicationarea = all;
                }
                field("Bank Code"; Rec."Bank Code")
                {
                    Applicationarea = all;
                }
                field("Branch Code"; Rec."Branch Code")
                {
                    Applicationarea = all;
                }
                field("Bank Name"; Rec."Bank Name")
                {
                    Applicationarea = all;
                }
                field("Branch Name"; Rec."Branch Name")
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

