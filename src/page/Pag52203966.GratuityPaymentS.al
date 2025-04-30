page 52203966 "Gratuity Payments"
{
    ApplicationArea = All;
    Caption = 'Gratuity PaymentS';
    PageType = List;
    SourceTable = "Gratuity Payments";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Employee No."; Rec."Employee No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Employee No. field.', Comment = '%';
                }
                field("Contract Start Date"; Rec."Contract Start Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Contract Start Date field.', Comment = '%';
                }
                field("Contract End Date"; Rec."Contract End Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Contract End Date field.', Comment = '%';
                }
                field("Gratuity Amount"; Rec."Gratuity Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Gratuity Amount field.', Comment = '%';
                }
                field("Attachment Gratuity Amount"; Rec."Attachment Gratuity Amount")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Attachment Gratuity field.', Comment = '%';
                }
                field("Basic Pay"; Rec."Basic Pay")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Basic Pay field.', Comment = '%';
                }
                field("Attachment Basic Pay"; Rec."Attachment Basic Pay")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Attachment Basic Pay field.', Comment = '%';
                }
                field("Payroll Period"; Rec."Payroll Period")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Payroll Period field.', Comment = '%';
                }
                field(Paid; Rec.Paid)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Paid field.', Comment = '%';
                }
            }
        }
    }
}
