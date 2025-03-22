page 52203921 "Underwriter Policy Types"
{
    ApplicationArea = All;
    Caption = 'Underwriter Policy Types';
    PageType = List;
    SourceTable = "Underwriter Policy Types";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Policy Code";Rec."Policy Code")
                {
                    ToolTip = 'Specifies the value of the Policy Code field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Underwriter; Rec.Underwriter)
                {
                    ToolTip = 'Specifies the value of the Underwriter field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Policy Type"; Rec."Policy Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Policy Type field.', Comment = '%';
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
