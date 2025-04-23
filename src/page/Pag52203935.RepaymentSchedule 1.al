page 52203935 "Repayment Schedule"
{
    ApplicationArea = All;
    Caption = 'Repayment Schedule';
    PageType = ListPart;
    SourceTable = "Repayment Schedule";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Request No."; Rec."Request No.")
                {
                    ApplicationArea =Basic;
                    ToolTip = 'Specifies the value of the Request No. field.', Comment = '%';
                }
                 field("Installment No."; Rec."Installment No.")
                {
                    ApplicationArea =Basic;
                    ToolTip = 'Specifies the value of the Installment No. field.', Comment = '%';
                }
                field("Expected Date"; Rec."Expected Date")
                {
                    ApplicationArea =Basic;
                    ToolTip = 'Specifies the value of the Expected Date field.', Comment = '%';
                }
                field(Month; Rec.Month)
                {
                    ApplicationArea =Basic;
                    ToolTip = 'Specifies the value of the Month field.', Comment = '%';
                }
                field("Principal Amount"; Rec."Principal Amount")
                {
                    ApplicationArea =Basic;
                    ToolTip = 'Specifies the value of the Principal Amount field.', Comment = '%';
                }
            
                field("Interest Amount"; Rec."Interest Amount")
                {
                    ApplicationArea =Basic;
                    ToolTip = 'Specifies the value of the Interest Amount field.', Comment = '%';
                }
                field("Installment Amount"; Rec."Installment Amount")
                {
                    ApplicationArea =Basic;
                    ToolTip = 'Specifies the value of the Installment Amount field.', Comment = '%';
                }
                
                
                field("Running Balance"; Rec."Running Balance")
                {
                    ApplicationArea =Basic;
                    ToolTip = 'Specifies the value of the Running Balance field.', Comment = '%';
                }
            }
        }
    }
}
