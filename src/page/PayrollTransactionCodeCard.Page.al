page 52203770 "Payroll Transaction Code Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Payroll Transaction Code";

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Transaction Code"; Rec."Transaction Code")
                {
                    Editable = true;
                    ApplicationArea = all;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    Applicationarea = all;
                }
                field("Transaction Name"; Rec."Transaction Name")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    Applicationarea = all;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Applicationarea = all;
                }
                field(Frequency; Rec.Frequency)
                {
                    ValuesAllowed = Fixed, Varied;
                    ApplicationArea = all;
                }
                field("Balance Type"; Rec."Balance Type")
                {
                    ValuesAllowed = None, Increasing, Reducing;
                }
                field("Is Cash"; Rec."Is Cash")
                {
                    Applicationarea = all;
                }
                field(Taxable; Rec.Taxable)
                {
                    Applicationarea = all;
                }
                field("Do not prorate"; Rec."Do not prorate")
                {
                    ApplicationArea = all;
                }
                field("Is Formula"; Rec."Is Formula")
                {
                    Applicationarea = all;
                }
                field(Formula; Rec.Formula)
                {
                    Applicationarea = all;
                }
                field("Has Upper Limit"; Rec."Has Upper Limit")
                {
                    Applicationarea = all;
                }
                field("Upper Limit"; Rec."Upper Limit")
                {
                    Applicationarea = all;
                }
                field("Include Employer Deduction"; Rec."Include Employer Deduction")
                {
                    Applicationarea = all;
                }
                field("Employer Deduction"; Rec."Employer Deduction")
                {
                    Applicationarea = all;
                }
                field("Is Formula for employer"; Rec."Is Formula for employer")
                {
                    Applicationarea = all;
                }
                field("Is Pension"; Rec."Is Pension")
                {
                    Applicationarea = all;
                }
                field("GL Account"; Rec."GL Account")
                {
                    Applicationarea = all;
                }
                field("GL Employee Account"; Rec."GL Employee Account")
                {
                    Caption = 'GL Employer Account';
                    ApplicationArea = all;
                }
                field(Subledger; Rec.Subledger)
                {
                    Caption = 'Posting to Subledger';
                    Applicationarea = all;
                }
                field("P10 Allowance Type"; Rec."P10 Allowance Type")
                {
                    Applicationarea = all;
                }
                field("For Every Employee"; Rec."For Every Employee")
                {
                    Applicationarea = all;
                }
                field("Employee Category"; Rec."Employee Category")
                {
                    Applicationarea = all;
                }
                field("Specific Month"; Rec."Specific Month")
                {
                    Applicationarea = all;
                }
                field(Amount; Rec.Amount)
                {
                    Applicationarea = all;
                }
            }
            group("Other Set-Ups")
            {
                Caption = 'Other Set-Ups';
                field("Special Transactions3"; Rec."Special Transactions")
                {
                    Caption = 'Special Transactions';
                    ApplicationArea = all;
                }
                field("Deduct Premium"; Rec."Deduct Premium")
                {
                    Applicationarea = all;
                }
                field("IsCoop/LnRep2"; Rec."IsCoop/LnRep")
                {
                    Caption = 'Coop Parameter';
                    ApplicationArea = all;
                }
                field("coop parameters"; Rec."coop parameters")
                {
                    DrillDown = false;
                    ApplicationArea = all;
                }
                field("Principal Loan"; Rec."Principal Loan")
                {
                    Applicationarea = all;
                }
                field("Interest Rate"; Rec."Interest Rate")
                {
                    Applicationarea = all;
                }
                field(Suspended; Rec.Suspended)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }
}

