page 52203567 "Exit Quiz List"
{
    CardPageID = "Exit Quiz Card";
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Exit Quiz Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Exit No."; Rec."Exit No.")
                {
                    Applicationarea = all;
                }
                field("Employee No."; Rec."Employee No.")
                {
                    Applicationarea = all;
                }
                field("Quiz No."; Rec."Quiz No.")
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Title")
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

