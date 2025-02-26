page 52203666 "Key Career Dev Strengths"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Key Strengths Career Goals";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No."; Rec."Line No.")
                {
                    Applicationarea = all;
                }
                field("Appraisal No."; Rec."Appraisal No.")
                {
                    Applicationarea = all;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                }
                field(Strength; rec.Strength)
                {
                    Applicationarea = all;
                }
                field("Goal Line No."; Rec."Goal Line No.")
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

