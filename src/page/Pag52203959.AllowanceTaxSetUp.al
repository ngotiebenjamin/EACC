page 52203959 "Allowance Tax Set Up"
{
   PageType = List;
    SourceTable = "Allowance Tax Set Up";
    Caption = 'Allowance Deduction Set Up';
    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Tax Code"; Rec."Tax Code")
                {
                    ApplicationArea = All;
                }
                field("Description"; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Tax Percentage"; Rec."Tax Percentage")
                {
                    ApplicationArea = All;
                }
                field("Tax Account"; Rec."Tax Account")
                {
                    ApplicationArea = All;
                }
                field("AHL Expense Account"; Rec."AHL Expense Account")
                {
                    ApplicationArea = All;
                }
                field("AHL Liability"; Rec."AHL Liability")
                {
                    ApplicationArea = All;
                }
                field("Calculation Method"; Rec."Calculation Method")
                {
                    ApplicationArea = All;
                }
                field("Bracket Table"; Rec."Bracket Table")
                {
                    ApplicationArea = All;
                }
                field("Tax"; Rec."Tax")
                {
                    ApplicationArea = All;
                }
                field("Reduces Tax"; Rec."Reduces Tax")
                {
                    ApplicationArea = All;
                }

            }
        }
    }
}

