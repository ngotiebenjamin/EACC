page 52203921 "Policy Types"
{
    ApplicationArea = All;
    Caption = 'Policy Types';
    PageType = List;
    SourceTable = "Policy Types";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Policy Type"; Rec."Policy Type")
                {
                    ToolTip = 'Specifies the value of the Policy Type field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                    ApplicationArea = All;
                }
            }
        }
    }
}
