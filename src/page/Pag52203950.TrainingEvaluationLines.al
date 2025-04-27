page 52203950 "Training Evaluation Lines"
{
    ApplicationArea = All;
    Caption = 'Training Evaluation Lines';
    PageType = ListPart;
    SourceTable = "Training Evaluation Line";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Evaluation No."; Rec."Evaluation No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Evaluation No. field.', Comment = '%';
                }
                field("Area Of Study"; Rec."Area Of Study")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Area Of Study field.', Comment = '%';
                }
                field(Relevance; Rec.Relevance)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Relevance field.', Comment = '%';
                }
                field("Impact On Work Delivery"; Rec."Impact On Work Delivery")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Impact On Work Delivery field.', Comment = '%';
                }
                field(Remark; Rec.Remark)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Remark field.', Comment = '%';
                }
                field(Recommended; Rec.Recommended)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Recommended field.', Comment = '%';
                }
            }
        }
    }
}
