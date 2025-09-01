page 52203839 "Shortlist Preference"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Shortlist Preference";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Interview Preference"; Rec."Interview Preference")
                {
                    Applicationarea = all;
                }
                field(Sequence; Rec.Sequence)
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

