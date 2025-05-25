table 52203802 "Renewal Frequency"
{
    Caption = 'Renewal Frequency';
    LookupPageId ="Renewal Frequency";
    DrillDownPageId = "Renewal Frequency";
    
    fields
    {
        field(1; Frequency; Text[50])
        {
            Caption = 'Frequency';
        }
    }
    keys
    {
        key(PK; Frequency)
        {
            Clustered = true;
        }
    }
}
