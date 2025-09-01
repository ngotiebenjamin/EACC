page 52203928 "Handover Notes"
{
    ApplicationArea = All;
    Caption = 'Handover Notes';
    PageType = ListPart;
    SourceTable = "Leave Handover Notes";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Leave Application No."; Rec."Leave Application No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Leave Application No. field.', Comment = '%';
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Line No. field.', Comment = '%';
                }
                field(Note; Rec.Note)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Note field.', Comment = '%';
                }
            }
        }
    }
}
