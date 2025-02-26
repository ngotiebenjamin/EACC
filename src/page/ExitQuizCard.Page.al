page 52203566 "Exit Quiz Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Exit Quiz Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Editable = false;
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
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Applicationarea = all;
                }
                field("Date Submited"; Rec."Date Submited")
                {
                    Applicationarea = all;
                }
                field("Date Generated"; Rec."Date Generated")
                {
                    Applicationarea = all;
                }
            }
            part(Control13; "Exit Quiz Subform")
            {
                Editable = false;
                SubPageLink = "Employee No." = FIELD("Employee No."),
                              "Quiz No." = FIELD("Quiz No."),
                              "Exit No." = FIELD("Exit No.");
            }
        }
    }

    actions
    {
    }
}

