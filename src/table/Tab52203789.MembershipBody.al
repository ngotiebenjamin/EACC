table 52203789 "Membership Body"
{
    Caption = 'Membership Body';
    LookupPageId = "Membership Bodies";
    DrillDownPageId = "Membership Bodies";
    
    fields
    {
        field(1; Body; Text[100])
        {
            Caption = 'Body';
        }
    }
    keys
    {
        key(PK; Body)
        {
            Clustered = true;
        }
    }
}
