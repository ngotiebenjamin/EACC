page 52203961 "Allowance Deduction Setup"
{
    ApplicationArea = All;
    Caption = 'Allowance Deduction Setup';
    PageType = List;
    SourceTable = "Allowance Deduction Setup";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Allowance; Rec.Allowance)
                {
                    ApplicationArea = All;
                }
                field("Transaction Code"; Rec."Transaction Code")
                {
                    ApplicationArea = All;
                }
                field("Calculation Method"; Rec."Calculation Method")
                {
                    ApplicationArea = All;
                }
                field(Rate; Rec.Rate)
                {
                    ApplicationArea = All;
                }
                field("Bracket Table"; Rec."Bracket Table")
                {
                    ApplicationArea = All;
                }
                field("Account No."; Rec."Account No.")
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}
