page 52203884 "Training Need Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Training Need";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Code"; rec."Document No")
                {
                    Applicationarea = all;
                }
                field(Description; rec.Description)
                {
                    Applicationarea = all;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                }
                field("Employee Specific"; Rec."Employee Specific")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("From Appraisal"; Rec."From Appraisal")
                {
                    Applicationarea = all;
                }
                field("Appraisal Calender"; Rec."Appraisal Calender")
                {
                    Applicationarea = all;
                }
                field("Appraisal Period"; Rec."Appraisal Period")
                {
                    Applicationarea = all;
                }
                field(Supervisor; rec.Supervisor)
                {
                    Editable = false;
                }
                field("Training Source"; Rec."Training Source")
                {
                    Applicationarea = all;
                }
                field("Training Objective"; Rec."Training Objective")
                {
                    Applicationarea = all;
                }
                field("Training Category"; Rec."Training Category")
                {
                    Applicationarea = all;
                }
                field("Proposed Trainer"; Rec."Proposed Trainer")
                {
                    Applicationarea = all;
                }
                field("Training Mode";Rec."Training Mode")
                {
                    ApplicationArea = Basic;
                }
                field("Status"; rec.Status)
                {
                    Applicationarea = all;
                }
                field("Approved Cost"; Rec."Approved Cost")
                {
                    Applicationarea = all;
                }
                field("Group"; rec.Group)
                {
                    Applicationarea = all;
                }
                field("Target Group"; Rec."Target Group")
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

