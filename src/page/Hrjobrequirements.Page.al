page 52203591 "Hr job requirements"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Hr Job Requirements";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field(Requirement; Rec.Requirement)
                {
                    Applicationarea = all;
                }
                field("Requirment Description"; Rec."Requirement Description")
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
            action("Requirement Specifications")
            {
                Image = Add;
                ApplicationArea = all;
                RunObject = Page "Job Req. Specifications";
                RunPageLink = "Job Id" = FIELD("Job ID"),
                Nature = field(Requirement),
                              "Requirement Line No" = FIELD("Line No");
            }
        }
    }
}

