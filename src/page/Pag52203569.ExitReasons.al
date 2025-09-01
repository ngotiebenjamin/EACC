page 52203569 "Exit Reasons"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Exit Reasons";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Reason Code"; Rec."Reason Code")
                {
                    Applicationarea = all;
                }
                field("Reason Description"; Rec."Reason Description")
                {
                    Applicationarea = all;
                }
                field(Self; Rec.Self)
                {
                    Applicationarea = all;
                }
                field("Human Resource"; Rec."Human Resource")
                {
                    Applicationarea = all;
                }
                field("Pay Gratuity"; Rec."Pay Gratuity")
                {
                    Applicationarea = all;
                }
                field("End of Contract"; Rec."End of Contract")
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

