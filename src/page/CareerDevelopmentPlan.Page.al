page 52203465 "Career Development Plan"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Career Development Goals";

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
                field("Career Development Goal"; Rec."Career Development Goal")
                {
                    Applicationarea = all;
                }
                field("Estimate Start Date"; Rec."Estimate Start Date")
                {
                    Applicationarea = all;
                }
                field("Estimate End Date"; Rec."Estimate End Date")
                {
                    Applicationarea = all;
                }
                field(Duration; Rec.Duration)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Strengths)
            {
                action("&Strengths")
                {
                    Image = Add;
                    ApplicationArea = all;
                    RunObject = Page "Key Career Dev Strengths";
                    RunPageLink = "Goal Line No." = FIELD("Line No."),
                                  "Appraisal No." = FIELD("Appraisal No."),
                                  "Employee No." = FIELD("Employee No.");
                }
            }
        }
    }
}

