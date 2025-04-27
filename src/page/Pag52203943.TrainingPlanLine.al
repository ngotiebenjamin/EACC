page 52203943 "Training Plan Line"
{
    ApplicationArea = All;
    Caption = 'Training Plan Line';
    PageType = ListPart;
    SourceTable = "Training Plan Line";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Training Calender"; Rec."Training Calender")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Plan No. field.', Comment = '%';
                }
                field("Need No."; Rec."Need No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Need No. field.', Comment = '%';
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line No. field.', Comment = '%';
                }
                 field("Type"; Rec."Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Type field.', Comment = '%';
                }
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Employee No. field.', Comment = '%';
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Employee Name field.', Comment = '%';
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Global Dimension 1 Code field.', Comment = '%';
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Global Dimension 2 Code field.', Comment = '%';
                }
                field(Supervisor; Rec.Supervisor)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Supervisor field.', Comment = '%';
                }
                
                
                field("Training Title"; Rec."Training Title")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Training Title field.', Comment = '%';
                }
                field("Training Need Description"; Rec."Training Need Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Training Need Description field.', Comment = '%';
                }
                field("Training Objective"; Rec."Training Objective")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Training Objective field.', Comment = '%';
                }
                field("Training Category"; Rec."Training Category")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Training Category field.', Comment = '%';
                }
                field("Category Name"; Rec."Category Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Category Name field.', Comment = '%';
                }
                field("Training Mode"; Rec."Training Mode")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Training Mode field.', Comment = '%';
                }
                field("Training Source"; Rec."Training Source")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Training Source field.', Comment = '%';
                }
                field(Trainer; Rec.Trainer)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Trainer field.', Comment = '%';
                }
                field("Trainer Name"; Rec."Trainer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Trainer Name field.', Comment = '%';
                }
                field("Total Cost";Rec."Total Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Total Cost field.', Comment = '%';
                }
                field(Status;Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
               
            }
        }
    }
    actions{
        area(Processing)
        {
            action("Training Plan Cost")
            {
                ApplicationArea = All;
                Image = Cost;
                
                trigger OnAction()
                var
                    TrainingPlanCost: Page "Training Plan Cost";
                    TraingPlanCostRec: Record "Training Plan Cost";
                begin
                    TraingPlanCostRec.Reset();
                    TraingPlanCostRec.SetRange("Training Calender",Rec."Training Calender");
                    TraingPlanCostRec.SetRange("Plan Line No.",Rec."Line No.");
                    TrainingPlanCost.SetTableView(TraingPlanCostRec);
                    TrainingPlanCost.RunModal();
                end;
            }
            action(Apply)
            {
                ApplicationArea = All;
                Image = Apply;
                Visible = (Rec.Status = Rec.Status::Approved);
                trigger OnAction()
                var
            
                begin
                    TrainingManagement.ApplyTrainingFromTrainingPlan(Rec."Training Calender",Rec."Line No.");
                end;
            }
        }
    }
    var
    TrainingManagement: Codeunit "Hr Training Management";
}
