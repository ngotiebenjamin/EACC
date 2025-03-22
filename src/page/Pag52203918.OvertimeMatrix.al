page 52203918 "Overtime Matrix"
{
   ApplicationArea = All;
    Caption = 'Overtime Matrix';
    PageType = List;
    SourceTable = "Overtime Matrix";
    UsageCategory = Lists;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Overtime Code"; Rec."Overtime Code")
                {
                    ToolTip = 'Specifies the value of the Overtime Code field.', Comment = '%';
                    ApplicationArea = Basic;
                }
                field("Overtime Factor"; Rec."Overtime Factor")
                {
                    ToolTip = 'Specifies the value of the Overtime Factor field.', Comment = '%';
                    ApplicationArea = Basic;
                }
                field("Non-Working Day"; Rec."Non-Working Day")
                {
                    ToolTip = 'Specifies the value of the Non-Working Day field.', Comment = '%';
                    ApplicationArea = Basic;
                }
            }
        }
    }
}
