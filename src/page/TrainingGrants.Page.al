page 52203883 "Training Grants"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Training Grants";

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
                field("Donor Code"; Rec."Donor Code")
                {
                    Applicationarea = all;
                }
                field("Donor Name"; Rec."Donor Name")
                {
                    Applicationarea = all;
                }
                field("Percentage"; Rec.Percentage)
                {
                    Applicationarea = all;
                }
                field("LineNo"; Rec.LineNo)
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

