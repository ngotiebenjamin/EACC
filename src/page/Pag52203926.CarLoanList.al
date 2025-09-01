page 52203926 "Car Loan List"
{
    ApplicationArea = All;
    Caption = 'Car Loan List';
    PageType = List;
    SourceTable = "Request Header";
    CardPageId = "Car Loan Card";
    SourceTableView = where("Request Type" = const("Car Loan"));
    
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
