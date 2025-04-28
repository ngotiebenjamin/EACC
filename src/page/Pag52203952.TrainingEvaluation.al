page 52203952 "Training Evaluation"
{
    ApplicationArea = All;
    Caption = 'Training Evaluation';
    PageType = Card;
    SourceTable = "Training Evaluation";
    
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                }
                field("Training Application No."; Rec."Training Application No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Training Application No. field.', Comment = '%';
                }
                field("Training Need"; Rec."Training Need")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Training Need field.', Comment = '%';
                }
                field("Training Objective"; Rec."Training Objective")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Training Objective field.', Comment = '%';
                }
                field("Training Title"; Rec."Training Title")
                {
                    ToolTip = 'Specifies the value of the Training Title field.', Comment = '%';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Start Date field.', Comment = '%';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the End Date field.', Comment = '%';
                }
                field(Attended; Rec.Attended)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Attended field.', Comment = '%';
                }
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Employee No. field.', Comment = '%';
                }
                field("Reason for Not Attending"; Rec."Reason for Not Attending")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Reason for Not Attending field.', Comment = '%';
                }
            }
            part("Training Evaluation Lines"; "Training Evaluation Lines")
            {
                ApplicationArea = All;
                Caption = 'Training Evaluation Lines';
                SubPageLink = "Evaluation No." = field("No.");
                UpdatePropagation = Both;
            }
        }
         area(factboxes)
        {
           
            part("Attached Documents"; "Document Attachment Factbox")
            {
                ApplicationArea = All;
                Caption = 'Attachments';
                SubPageLink = "Table ID" = const(Database::"Training Evaluation"),
                              "No." = field("No.");
            }
        }
    }
    actions{
        area(Processing)
        {
           
                action(Submit)
                {
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedCategory = Process;
                    Caption = 'Submit';
                    Image = SendTo;
                    ToolTip = 'Submits the training evaluation.';
                    Visible = (Rec.Status = Rec.Status::Draft);
                    trigger OnAction()
                    begin
                        TrainingMangement.SubmitTrainingEvaluation(Rec."No.");
                    end;
                }
            
        }
    }
    var
    TrainingMangement: Codeunit "HR Training Management";
}
