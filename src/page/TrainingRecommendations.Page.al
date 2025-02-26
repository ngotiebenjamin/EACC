page 52203887 "Training Recommendations"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Appraisal Training Rec.";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Training Area"; Rec."Training Area")
                {
                    Applicationarea = all;
                }
                field("Training Description"; Rec."Training Description")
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

