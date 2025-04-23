page 52203933 "Mortgage List"
{
    ApplicationArea = All;
    Caption = 'Mortgage List';
    PageType = List;
    SourceTable = "Request Header";
    SourceTableView = where("Request Type" = const("Mortgage"));
    CardPageId = "Mortgage Card";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                 field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the value of the No. field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Employee Name field.', Comment = '%';
                }
                field("Employee No."; Rec."Employee No.")
                {
                    ToolTip = 'Specifies the value of the Employee No. field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Amount Requested"; Rec."Amount Requested")
                {
                    ToolTip = 'Specifies the value of the Amount Requested field.', Comment = '%';
                    ApplicationArea = All;
                }
            }
        }
    }
}
