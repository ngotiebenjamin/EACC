page 52203782 "Personal Account Clearance"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Personal Account  Exit Form";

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
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field("Item Description"; Rec."Item Description")
                {
                    Applicationarea = all;
                }
                field("Item Worth"; Rec."Item Worth")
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

