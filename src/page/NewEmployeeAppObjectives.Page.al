page 52203734 "New Employee App. Objectives"
{
    DeleteAllowed = false;
    InsertAllowed = true;
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Employee Appraisal KRAs";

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
                field("Appraisal No"; Rec."Appraisal No")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field(Objective; Rec.KRA)
                {
                    Applicationarea = all;
                }
                field("New Emp. Self Rating"; Rec."New Emp. Self Rating")
                {
                    Applicationarea = all;
                }
                field("New Emp. Comments"; Rec."New Emp. Comments")
                {
                    Applicationarea = all;
                }
                field("New Emp. Supervisor Rating"; Rec."New Emp. Supervisor Rating")
                {
                    Applicationarea = all;
                }
                field("New Emp. Supervisor Comment"; Rec."New Emp. Supervisor Comment")
                {
                    Applicationarea = all;
                }
                field("New Emp. Hr Rating"; Rec."New Emp. Hr Rating")
                {
                    Applicationarea = all;
                }
                field("New Emp. Hr Comments"; Rec."New Emp. Hr Comments")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("KPI's")
            {
                action("&KPI's")
                {
                    Image = Add;
                    ApplicationArea = all;
                    RunObject = Page "Employee Appraisal KPI's";
                    RunPageLink = "KRA Line No" = FIELD("Line No"),
                                  "Appraisal No" = FIELD("Appraisal No"),
                                  "Employee No" = FIELD("Employee No");
                }
            }
        }
    }
}

