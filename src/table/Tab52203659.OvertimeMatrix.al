table 52203659 "Overtime Matrix"
{
    Caption = 'Overtime Matrix';
   DrillDownPageId = "Overtime Matrix";
    LookupPageId = "Overtime Matrix";
    
    fields
    {
        field(1; "Overtime Code"; Code[20])
        {
            Caption = 'Overtime Code';
        }
        field(2; "Overtime Factor"; Decimal)
        {
            Caption = 'Overtime Factor';
        }
        field(3; "Non-Working Day"; Boolean)
        {
            Caption = 'Non-Working Day';
        }
    }
    keys
    {
        key(PK; "Overtime Code")
        {
            Clustered = true;
        }
    }
}
