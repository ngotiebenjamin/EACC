page 52203595 "Hr Job Responsibilities"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Hr Job Responsibility";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No"; Rec."Line No")
                {
                    Editable = false;
                }
                field("Job ID"; Rec."Job ID")
                {
                    Applicationarea = all;
                }
                field("Responsibility Description"; Rec."Responsibility Description")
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
            action("Responsibility Specifications")
            {
                Image = Add;
                ApplicationArea = all;
                RunObject = Page "Job Resp. Specifications";
                RunPageLink = "Job Id" = FIELD("Job ID"),
                              "Responsibility Line No" = FIELD("Line No");
            }
        }
    }
}

