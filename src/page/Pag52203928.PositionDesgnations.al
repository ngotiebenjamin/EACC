page 52203928 "Position Designations"
{
    ApplicationArea = All;
    Caption = 'Position Designations';
    PageType = List;
    SourceTable = "Position Designation";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Job Id"; Rec."Job Id")
                {
                    ToolTip = 'Specifies the value of the Job Id field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Dimension Code"; Rec."Dimension Code")
                {
                    ToolTip = 'Specifies the value of the Dimension Code field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Dimension Value"; Rec."Dimension Value")
                {
                    ToolTip = 'Specifies the value of the Dimension Value field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Establishment; Rec.Establishment)
                {
                    ToolTip = 'Specifies the value of the Establishment field.', Comment = '%';
                    ApplicationArea = All;
                }
            }
        }
    }
}
