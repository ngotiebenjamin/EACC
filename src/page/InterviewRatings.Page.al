page 52203648 "Interview Ratings"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Interview Ratings";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field("Rating"; rec.Rating)
                {
                    Applicationarea = all;
                }
                field("Rating Description"; Rec."Rating Description")
                {
                    Applicationarea = all;
                }
                field("Percentage"; rec.Percentage)
                {
                    Applicationarea = all;
                }
                field("Lower Limit"; Rec."Lower Limit")
                {
                    Applicationarea = all;
                }
                field("Upper Limit"; Rec."Upper Limit")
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

