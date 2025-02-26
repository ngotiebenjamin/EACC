page 52203665 "Kenya Bank Codes"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Kenya Bank Codes";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Bank Code"; Rec."Bank Code")
                {
                    Applicationarea = all;
                }
                field("Bank Name"; Rec."Bank Name")
                {
                    Applicationarea = all;
                }
                field(Location; Rec.Location)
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

