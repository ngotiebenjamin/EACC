page 52203959 "Allowance Tax Set Up"
{
   PageType = List;
    SourceTable = "Allowance Tax Set Up";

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

            }
        }
    }
}

