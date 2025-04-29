table 52203777 "Allowance Related Transaction"
{
    Caption = 'Allowance Related Transaction';
    LookupPageId ="Allowance Related Transactions";
    DrillDownPageId = "Allowance Related Transactions";
    
    fields
    {
        field(1; Allowance; Code[20])
        {
            Caption = 'Allowance';
        }
        field(2; "Transaction Code"; Code[20])
        {
            Caption = 'Transaction Code';
        }
        field(3; Rate; Decimal)
        {
            Caption = 'Rate';
        }
    }
    keys
    {
        key(PK; Allowance,"Transaction Code")
        {
            Clustered = true;
        }
    }
}
