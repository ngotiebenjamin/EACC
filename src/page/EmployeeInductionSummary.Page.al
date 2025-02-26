page 52203547 "Employee Induction Summary"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Employee Induction Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Induction No"; Rec."Induction No")
                {
                    Applicationarea = all;
                }
                field("Section"; Rec.Section)
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                field("Employee comments"; Rec."Employee comments")
                {
                    Applicationarea = all;
                }
                field("Inductor Comments"; Rec."Inductor Comments")
                {
                    Applicationarea = all;
                }
                field("Attended"; Rec.Attended)
                {
                    Applicationarea = all;
                }
                field("Reason for Failure"; Rec."Reason for Failure")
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

