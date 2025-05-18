page 52203881 "Training Cost Breakdown"
{
    PageType = listPart;
    Applicationarea = all;
    
    SourceTable = "Training Cost Breakdown";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Application No"; Rec."Application No")
                {
                    Applicationarea = all;
                }
                field("Cost Description"; Rec."Cost Description")
                {
                    Applicationarea = all;
                }
                field(Amount; Rec.Amount)
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
                {
                    Visible = false;
                }
                field(Editable; Rec.Editable)
                {
                    Editable = false;
                    Visible = false;
                }
                field("Need Line No"; Rec."Need Line No")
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

