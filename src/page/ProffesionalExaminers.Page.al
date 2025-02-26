page 52203797 "Proffesional Examiners"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Professional Examiners";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Professional Examiner"; Rec."Professional Examiner")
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

