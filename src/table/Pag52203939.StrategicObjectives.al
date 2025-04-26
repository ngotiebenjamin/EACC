page 52203939 "Strategic Objectives"
{
    ApplicationArea = All;
    Caption = 'Strategic Objective List';
    PageType = List;
    SourceTable = "Strategic Objective";
    CardPageId = "Strategic Objective";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Strategic Objective"; Rec."Strategic Objective")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Strategic Objective field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                field(Outline; Rec.Outline)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Outline field.', Comment = '%';
                }
            }
        }
    }
}
