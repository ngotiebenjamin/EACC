page 52203576 "Final Dues Calculations"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Final Dues Calculation";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                }
                field("Exit No"; Rec."Exit No")
                {
                    Applicationarea = all;
                }
                field("Description"; Rec.Description)
                {
                    Applicationarea = all;
                }
                field("Amount"; Rec.Amount)
                {
                    Applicationarea = all;
                }
                field("Include in Payment"; Rec."Include in Payment")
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

