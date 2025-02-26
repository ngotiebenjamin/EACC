table 52203747 "Shortlist Comment"
{
    Caption = 'Shortlist Comment';
    LookupPageId ="Shortlist Comments";
    DrillDownPageId = "Shortlist Comments";
    
    fields
    {
        field(1; Comment; Text[250])
        {
            Caption = 'Comment';
        }
    }
    keys
    {
        key(PK; Comment)
        {
            Clustered = true;
        }
    }
}
