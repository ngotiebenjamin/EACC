table 52203760 "Document Types"
{
    Caption = 'Document Types';
    LookupPageId = "Document Types";
    DrillDownPageId = "Document Types";
    
    fields
    {
        field(1; Document; Text[100])
        {
            Caption = 'Document';
        }
    }
    keys
    {
        key(PK; Document)
        {
            Clustered = true;
        }
    }
}
