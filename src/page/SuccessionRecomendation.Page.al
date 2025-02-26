page 52203866 "Succession Recomendation"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Succession Recomendations";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Recomendation; Rec.Recomendation)
                {
                    Applicationarea = all;
                }
                field("Recomendation Description"; Rec."Recomendation Description")
                {
                    Applicationarea = all;
                }
                field("Goes To Interview"; Rec."Goes To Interview")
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

