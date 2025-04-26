page 52203942 "Training Need Cost"
{
    ApplicationArea = All;
    Caption = 'Cost Breakdown';
    PageType = ListPart;
    SourceTable = "Training Need Cost";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Need No."; Rec."Need No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Need No. field.', Comment = '%';
                }
                field("Line No"; Rec."Line No")
                {
                    Visible =false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line No field.', Comment = '%';
                }
                field("Need Type"; Rec."Need Type")
                {
                    Visible =false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Need Type field.', Comment = '%';
                }
                field("Cost Description"; Rec."Cost Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Cost Description field.', Comment = '%';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Amount field.', Comment = '%';
                }
                
            }
           
                field("Total Cost"; Rec."Total Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Total Cost field.', Comment = '%';
                }
            
        }
    }
}
