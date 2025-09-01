page 52203647 "Interview Preference"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Interview Preference";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Shortlist Preference"; Rec."Shortlist Preference")
                {
                    Applicationarea = all;
                }
                field("Send Regret Letter"; Rec."Send Regret Letter")
                {
                    Applicationarea = all;
                }
                field("Send offer Letter"; Rec."Send offer Letter")
                {
                    Applicationarea = all;
                }
                field("Send Polite Regret"; Rec."Send Polite Regret")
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

