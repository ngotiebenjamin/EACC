page 52203774 "Perfomance Level"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Appraisal Perfomance";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line Nos"; Rec."Line Nos")
                {
                    Applicationarea = all;
                }
                field("Perfomace Level"; Rec."Perfomace Level")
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

