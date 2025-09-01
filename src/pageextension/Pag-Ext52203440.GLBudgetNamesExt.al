pageextension 52203440 "G/L Budget Names Ext" extends "G/L Budget Names"
{
    layout
    {
        addafter(Description)
        {
            field("Start Date"; Rec."Start Date")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Start Date';
                ToolTip = 'Specifies the start date of the budget.';
            }
            field("End Date"; Rec."End Date")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'End Date';
                ToolTip = 'Specifies the end date of the budget.';
            }
        }
    }
}
