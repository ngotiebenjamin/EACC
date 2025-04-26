page 52203941 "Strategic Objectives Subform"
{
    ApplicationArea = All;
    Caption = 'Strategic Objectives Subform';
    PageType = ListPart;
    SourceTable = "Strategic Objectives";
    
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
            }
        }
    }
}
