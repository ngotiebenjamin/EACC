page 52204013 "Types of Employee"
{
    ApplicationArea = All;
    Caption = 'Types of Employee';
    PageType = List;
    SourceTable = "Type of Employee";
    UsageCategory = Administration;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Type of Employee"; Rec."Type of Employee")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Type of Employee field.', Comment = '%';
                }
                field("No series"; Rec."No series")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No series field.', Comment = '%';
                }
            }
        }
    }
}
