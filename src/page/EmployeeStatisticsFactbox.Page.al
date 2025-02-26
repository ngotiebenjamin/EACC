page 52203561 "Employee Statistics Factbox"
{
    PageType = CardPart;
    SourceTable = Employee;

    layout
    {
        area(content)
        {
            field(Balance; Rec.Balance)
            {
                DrillDownPageID = "Employee Ledger Entries";
            }
            // field("Balance (LCY)"; Rec."Balance (LCY)")
            // {
            //     DrillDownPageID = "Employee Ledger Entries";
            // }
            field("Unserended Imprest"; Rec."Unserended Imprest")
            {
            }
            field("Surrendered Imprest"; Rec."Surrendered Imprest")
            {
            }
        }
    }

    actions
    {
    }
}

