table 52203787 "Academic Grade"
{
    Caption = 'Academic Grade';
    LookupPageId = "Academic Grades";
    DrillDownPageId = "Academic Grades";
    
    fields
    {
        field(1; Level; Text[50])
        {
            Caption = 'Level';
        }
        field(2; Grade; Text[50])
        {
            Caption = 'Grade';
        }
    }
    keys
    {
        key(PK; Level,Grade)
        {
            Clustered = true;
        }
    }
}
