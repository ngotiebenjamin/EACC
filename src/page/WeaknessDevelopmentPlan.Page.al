page 52203897 "Weakness Development Plan"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Weakness Development Plan";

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
                field("Development Plan"; Rec."Development Plan")
                {
                    Applicationarea = all;
                }
                field("Wekaness Line No."; Rec."Wekaness Line No.")
                {
                    Applicationarea = all;
                }
                field("Training Category"; Rec."Training Category")
                {
                    Applicationarea = all;
                }
                field("Proposed Trainer"; Rec."Proposed Trainer")
                {
                    Applicationarea = all;
                }
                field("Training Need Description"; Rec."Training Need Description")
                {
                    Applicationarea = all;
                }
                field(Course; rec.Course)
                {
                    Applicationarea = all;
                }
                field("Total Cost"; Rec."Total Cost")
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
            action("Cost Break Down")
            {
                Image = Cost;
                ApplicationArea = all;
                RunObject = Page "Training Cost Breakdown";
                RunPageLink = "Application No" = FIELD("Appraisal No."),
                              "Need Line No" = FIELD("Line No.");
            }
        }
    }
}

