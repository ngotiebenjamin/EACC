page 52203940 "Strategic Objectives Subform"
{
    ApplicationArea = All;
    Caption = 'Strategic Objectives Subform';
    PageType = ListPart;
    AutoSplitKey = true;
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
    actions
    {
        area(Processing)
        {
                action(Strategies)
                {
                    Caption = 'Strategies';
                    Image = Add;
                    ApplicationArea = all;
                    RunObject = Page Strategies;
                    RunPageLink = "Strategic Objective" = FIELD("Strategic Objective Code"),
                                  "External Line No." = FIELD("Entry No.");
                }
        }
    }
}

