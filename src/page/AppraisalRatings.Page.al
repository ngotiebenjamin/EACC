page 52203442 "Appraisal Ratings"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Appraisal Ratings";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No"; Rec."Line No")
                {
                    ApplicationArea = all;
                }
                field(Rating; Rec.Rating)
                {
                    ApplicationArea = all;
                }
                field("Rating Description"; Rec."Rating Description")
                {
                    ApplicationArea = all;
                }
                field(Percentage; Rec.Percentage)
                {
                    ApplicationArea = all;
                }
                field("Lower Limit"; Rec."Lower Limit")
                {
                    ApplicationArea = all;
                }
                field("Upper Limit"; Rec."Upper Limit")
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

