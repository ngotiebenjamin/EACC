page 52203513 "Employee Appraisal Competence"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Employee Appraisal Competence";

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
                field("Appraisal Code"; Rec."Appraisal Code")
                {
                    Applicationarea = all;
                }
                field("Employee Code"; Rec."Employee Code")
                {
                    Applicationarea = all;
                }
                field(Category; Rec.Category)
                {
                    Applicationarea = all;
                }
                field("Maximum Weigth"; Rec."Maximum Weigth")
                {
                    Applicationarea = all;
                }
                field("Overal Rating"; Rec."Overal Rating")
                {
                    Applicationarea = all;
                }
                field("Total Weigth"; Rec."Total Weigth")
                {
                    Applicationarea = all;
                }
                field("Mid Year Overall Rating"; Rec."Mid Year Overall Rating")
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
            group(Behaviours)
            {
                action("&Behaviours")
                {
                    Image = Add;
                    ApplicationArea = all;
                    RunObject = Page "Employee Appraisal Behaviors";
                    RunPageLink = "Category Line No" = FIELD("Line No"),
                                  "Employee No" = FIELD("Employee Code"),
                                  "Appraisal Code" = FIELD("Appraisal Code");
                }
            }
        }
    }
}

