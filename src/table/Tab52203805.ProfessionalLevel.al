table 52203805 "Professional Level"
{
    Caption = 'Professional Level';
    LookupPageId = "Professional Levels";
    DrillDownPageId = "Professional Levels";
    
    fields
    {
        field(1; Level; Text[100])
        {
            Caption = 'Level';
        }
    }
    keys
    {
        key(PK; Level)
        {
            Clustered = true;
        }
    }
}
