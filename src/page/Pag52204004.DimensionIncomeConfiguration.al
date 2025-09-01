page 52204004 "Dimension Income Configuration"
{
    ApplicationArea = All;
    Caption = 'Income/Deduction Configuration';
    PageType = List;
     SourceTable = "Dimension Income Configuration";
    DataCaptionFields = Grade,Step,"Employee Posting group","Transaction Code";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Scale; Rec.Grade)
                {
                    Applicationarea = all;
                    ToolTip = 'Specifies the scale for the income or deduction.';
                }
                field("Employee Posting group";Rec."Employee Posting group")
                {
                    Applicationarea = all;
                }
                field("Transaction Code"; Rec."Transaction Code")
                {
                    Applicationarea = all;
                }
                field("Transaction Description"; Rec."Transaction Description")
                {
                    Applicationarea = all;
                }
                field(Amount; Rec.Amount)
                {
                    Applicationarea = all;
                }
                field("Dimension Code";Rec."Dimension Code")
                {
                    Applicationarea = all;
                    ToolTip = 'Specifies the dimension code for the income or deduction.';
                }
                field("Dimension Value";Rec."Dimension Value")
                {
                    Applicationarea = all;
                    ToolTip = 'Specifies the dimension value for the income or deduction.';
                }
            }
        }
    }

    actions
    {
    }
}


