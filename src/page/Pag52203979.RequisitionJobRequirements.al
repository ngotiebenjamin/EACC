page 52203979 "Requisition Job Requirements"
{
    ApplicationArea = All;
    Caption = 'Requisition Job Requirements';
    PageType = ListPart;
    SourceTable = "Requisition Job Requirements";
    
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
                RunObject = Page "Req Requirement Specifications";
                RunPageLink = "Requisition No." = field("Requisition No."),"Job Id" = FIELD("Job ID"),
                Nature = field(Requirement),
                              "Requirement Line No" = FIELD("Line No");
            }
        }
    }
}

