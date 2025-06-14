page 52203940 "Strategic Objective"
{
    ApplicationArea = All;
    Caption = 'Strategic Plan';
    PageType = Card;
    SourceTable = "Strategic Objective";
    
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Strategic Objective"; Rec."Strategic Objective")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Strategic Objective field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    MultiLine = true;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field(Outline; Rec.Outline)
                {
                    MultiLine = true;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Outline field.', Comment = '%';
                }
            }
            part("Strategic Objectives Subform"; "Strategic Objectives Subform")
            {
                ApplicationArea = All;
                Caption = 'Strategic Objectives Subform';
                SubPageLink = "Strategic Objective" = field("Strategic Objective");
                
            }
        }
    }
}
