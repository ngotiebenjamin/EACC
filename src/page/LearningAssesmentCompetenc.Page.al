page 52203670 "Learning Assesment - Competenc"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Development Learning Assesment";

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
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Appraisal No"; Rec."Appraisal No")
                {
                    Applicationarea = all;
                }
                field("Training Action"; Rec."Training Action")
                {
                    Applicationarea = all;
                }
                field("Due Date"; Rec."Due Date")
                {
                    Applicationarea = all;
                }
                field("Learning Hours"; Rec."Learning Hours")
                {
                    Applicationarea = all;
                }
                field("Status(Mid Year)"; Rec."Status(Mid Year)")
                {
                    Applicationarea = all;
                }
                field("Status(End Year)"; Rec."Status(End Year)")
                {
                    Applicationarea = all;
                }
                field(Comments; Rec.Comments)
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

