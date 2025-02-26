page 52203568 "Exit Quiz Subform"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Exit Quiz Lines";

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
                field("Quiz No."; Rec."Quiz No.")
                {
                    Applicationarea = all;
                }
                field("Exit No."; Rec."Exit No.")
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field("Question"; Rec.Question)
                {
                    Applicationarea = all;
                }
                field("Answer"; Rec.Answer)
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

