page 52203696 "Library Clearance Lines"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Library Exit Form";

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
                field("Book Description"; Rec."Book Description")
                {
                    Applicationarea = all;
                }
                field("Book Worth"; Rec."Book Worth")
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

