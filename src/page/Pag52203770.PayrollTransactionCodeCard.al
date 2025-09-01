page 52203770 "Payroll Transaction Code Card"
{
    PageType = Card;
    UsageCategory = Documents;
    Applicationarea = all;
    SourceTable = "Payroll Transaction Code";
    DataCaptionFields = "Transaction Code", "Transaction Name";
    layout
    {
        area(content)
        {
            group(General)
            {

                field("Transaction Code"; Rec."Transaction Code")
                {
                    Editable = true;
                    ApplicationArea = All;
                }
                field("Transaction Type"; Rec."Transaction Type")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    begin
                        CurrPage.Update(true);
                    end;
                }
                field("Transaction Name"; Rec."Transaction Name")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    ApplicationArea = All;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    ApplicationArea = All;
                }
                field(Frequency; Rec.Frequency)
                {
                    ApplicationArea = All;
                    ValuesAllowed = Fixed, Varied;
                }
                field("Balance Type"; Rec."Balance Type")
                {
                    ApplicationArea = All;
                    ValuesAllowed = None, Increasing, Reducing;
                }
                field(Statutory; Rec.Statutory)
                {
                    ApplicationArea = All;
                    Visible = DeductionVisible;
                }
                field("Applies To Secondary Employee"; Rec."Applies To Secondary Employee")
                {
                    ApplicationArea = All;

                }
                field("Non-Cash Benefit"; Rec."Non-Cash Benefit")
                {
                    ApplicationArea = All;
                    Visible = EarningsVisible;
                }
                field("Non-Regular Pay"; Rec."Non-Regular Pay")
                {
                    ApplicationArea = All;
                    Visible = EarningsVisible;
                }
                field(Taxable; Rec.Taxable)
                {
                    ApplicationArea = All;
                    Visible = EarningsVisible;
                }
                field("Reduces Taxable Pay"; Rec."Reduces Taxable Pay")
                {
                    ApplicationArea = All;
                    Visible = DeductionVisible;
                }
                field("Calculation Method"; Rec."Calculation Method")
                {
                    ApplicationArea = All;
                    trigger OnValidate()
                    BEGIN
                        CurrPage.Update(true);
                    END;
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                }
                field("Is Formula"; Rec."Is Formula")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Formula; Rec.Formula)
                {
                    ApplicationArea = All;
                    Visible = FormulaVisible;
                }
                field("Bracket Table"; Rec."Bracket Table")
                {
                    ApplicationArea = All;
                    //  Visible = Rec."Calculation Method" = Rec."Calculation Method"::"Bracket Table";
                }
                field("Basic Pay"; Rec."Basic Pay")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(PAYE; Rec.PAYE)
                {
                    ApplicationArea = All;
                    Visible = DeductionVisible;
                }
                field("Relief Code"; Rec."Relief Code")
                {
                    ApplicationArea = All;
                    Visible = DeductionVisible;
                }
                field("Interest Rate"; Rec."Interest Rate")
                {
                    ApplicationArea = All;
                }
                field("Include Employer Deduction"; Rec."Include Employer Deduction")
                {
                    ApplicationArea = All;
                }
                field("Employer Deduction"; Rec."Employer Deduction")
                {
                    ApplicationArea = All;
                }
                field("Is Formula for employer"; Rec."Is Formula for employer")
                {
                    ApplicationArea = All;
                }
                field("Is Pension"; Rec."Is Pension")
                {
                    ApplicationArea = All;
                }
                field("Salary Recovery"; Rec."Salary Recovery")
                {
                    ApplicationArea = All;
                }
                field("Parent Transaction Code"; Rec."Parent Transaction Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the parent transaction code for this transaction.';
                }
                field("GL Account"; Rec."GL Account")
                {
                    ApplicationArea = All;
                }
                field("GL Employee Account"; Rec."GL Employee Account")
                {
                    ApplicationArea = All;
                    Caption = 'GL Employer Account';
                }
                field(Subledger; Rec.Subledger)
                {
                    ApplicationArea = All;
                    Caption = 'Posting to Subledger';
                }
                field(CustomerPostingGroup; Rec.CustomerPostingGroup)
                {
                    ApplicationArea = All;
                    Caption = 'Debtor Posting Group';
                }
                field("P10 Allowance Type"; Rec."P10 Allowance Type")
                {
                    ApplicationArea = All;
                }
            }
            group("Other Set-Ups")
            {
                Caption = 'Other Set-Ups';
                field("Subject To Suspension"; Rec."Subject To Suspension")
                {
                    ApplicationArea = All;
                }
                field("Percentage To Hold"; Rec."Percentage To Hold")
                {
                    ApplicationArea = All;
                }
                field("Amount Preference"; Rec."Amount Preference")
                {
                    ApplicationArea = All;
                }
                field("Special Transactions3"; Rec."Special Transactions")
                {
                    ApplicationArea = All;
                    Caption = 'Special Transactions';
                }
                field("Repayment Method"; Rec."Repayment Method")
                {
                    ApplicationArea = All;
                }
                field("Fringe Benefit"; Rec."Fringe Benefit")
                {
                    ApplicationArea = All;
                }
                field("Deduct Premium"; Rec."Deduct Premium")
                {
                    ApplicationArea = All;
                }
                field("IsCoop/LnRep2"; Rec."IsCoop/LnRep")
                {
                    ApplicationArea = All;
                    Caption = 'Coop Parameter';
                }
                field("coop parameters"; Rec."coop parameters")
                {
                    ApplicationArea = All;
                    DrillDown = false;
                }
                field(Suspended; Rec.Suspended)
                {
                    ApplicationArea = All;
                }
                field("IsLeave Allowance"; Rec."IsLeave Allowance")
                {
                    ApplicationArea = All;
                }
                field("Loan Product Type"; Rec."Loan Product Type")
                {
                    ApplicationArea = All;
                }
                field("Based on Loans"; Rec."Based on Loans")
                {
                    ApplicationArea = All;
                }
                field("Interest Code"; Rec."Interest Code")
                {
                    ApplicationArea = All;
                    TableRelation = "Payroll Transaction Code"."Transaction Code";
                }
                field("Interest Percentage"; Rec."Interest Percentage")
                {
                    ApplicationArea = All;
                }
                field("Exempt Interest"; Rec."Exempt Interest")
                {
                    ApplicationArea = All;
                }
                field("Exclude From Voucher"; Rec."Exclude From Voucher")
                {
                    ApplicationArea = All;
                    Caption = 'Exclude From Journal Voucher';
                    ToolTip = 'Specifies whether this transaction code should be excluded from the journal voucher.';
                }

            }
            group(Reporting)
            {
                field("Show on Payroll Summary"; Rec."Show on Payroll Summary")
                {
                    ApplicationArea = All;
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
    var
        DeductionVisible: Boolean;
        EarningsVisible: Boolean;
        FormulaVisible: Boolean;

    trigger OnOpenPage()
    begin
        SetVisibleFields();
    end;

    trigger OnAfterGetRecord()
    begin
        SetVisibleFields();
    end;

    local Procedure SetVisibleFields()
    begin
        Case Rec."Transaction Type" of
            Rec."Transaction Type"::"Company Deduction",
                Rec."Transaction Type"::Deduction:
                begin
                    DeductionVisible := true;
                    EarningsVisible := false;
                end;
            Rec."Transaction Type"::Income:
                begin
                    DeductionVisible := false;
                    EarningsVisible := true;
                end;
        end;
        if Rec."Is Formula" = true then
            FormulaVisible := true
        else
            FormulaVisible := false;
    end;

}

