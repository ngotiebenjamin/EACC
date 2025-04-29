page 52203962 "Allowance Related Transactions"
{
    ApplicationArea = All;
    Caption = 'Allowance Related Transactions';
    PageType = List;
    SourceTable = "Allowance Related Transaction";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Allowance;Rec.Allowance)
                {
                    ApplicationArea = All;
                }
                field("Transaction Code";Rec."Transaction Code")
                {
                    ApplicationArea = All;
                }
                field(Rate;Rec.Rate)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
