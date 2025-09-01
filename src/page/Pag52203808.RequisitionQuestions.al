page 52203808 "Requisition Questions"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Requisition Questions";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Requisition No"; Rec."Requisition No")
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field(Question; Rec.Question)
                {
                    Applicationarea = all;
                }
                field(Category;Rec.Category)
                {
                    ApplicationArea = all;
                }
                field("Score"; Rec.Weight)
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

