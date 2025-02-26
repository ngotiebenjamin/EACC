page 52203633 "Induction Items"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Hr Induction Items";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Induction Item"; Rec."Induction Item")
                {
                    Applicationarea = all;
                }
                field(Department; Rec.Department)
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

