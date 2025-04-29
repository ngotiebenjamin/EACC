page 52203963 "Allowance Matrix"
{
    ApplicationArea = All;
    Caption = 'Allowance Matrix';
    PageType = List;
    SourceTable = "Allowance Matrix";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Request No."; Rec."Request No.")
                {
                    ToolTip = 'Specifies the value of the Request No. field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Employee No"; Rec."Employee No")
                {
                    ToolTip = 'Specifies the value of the Employee No field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("PD Transaction Code"; Rec."PD Transaction Code")
                {
                    ToolTip = 'Specifies the value of the PD Transaction Code field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Transaction Code";Rec."Transaction Code")
                {
                    ToolTip = 'Specifies the value of the Transaction Code field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Rate; Rec.Rate)
                {
                    ToolTip = 'Specifies the value of the Rate field.', Comment = '%';
                    ApplicationArea = All;
                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the value of the Amount field.', Comment = '%';
                    ApplicationArea = All;
                }
            }
        }
    }
}
