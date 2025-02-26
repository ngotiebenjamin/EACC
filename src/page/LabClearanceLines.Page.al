page 52203668 "Lab Clearance Lines"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Lab Exit Form";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee no"; Rec."Employee no")
                {
                    Applicationarea = all;
                }
                field("Exit no"; Rec."Exit no")
                {
                    Applicationarea = all;
                }
                field("Lab Item"; Rec."Lab Item")
                {
                    Applicationarea = all;
                }
                field(Returned; Rec.Returned)
                {
                    Applicationarea = all;
                }
                field(Number; Rec.Number)
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field("Form No"; Rec."Form No")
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

