page 52203882 "Training Costs"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Training Cost";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Description"; Rec.Description)
                {
                    Applicationarea = all;
                }
                field("G/L Account No."; Rec."G/L Account No.")
                {
                    Applicationarea = all;
                
                }
                field("Cost Type"; Rec."Cost Type")
                {
                    Applicationarea = all;
                    Caption = 'Cost Type';
                    ToolTip = 'Type of cost incurred for training.';
                
                }
            }
        }
    }

    actions
    {
    }
}

