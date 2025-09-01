page 52203924 "Policy Class"
{
    ApplicationArea = All;
    Caption = 'Policy Class';
    PageType = List;
    SourceTable = "Policy Class";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Class; Rec.Class)
                {
                    ToolTip = 'Specifies the value of the Class field.', Comment = '%';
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
