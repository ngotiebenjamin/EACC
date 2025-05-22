table 52203796 Channel
{
    Caption = 'Channel';
    LookupPageId = Channels;
    DrillDownPageId = Channels;
    
    fields
    {
        field(1; Channel; Text[50])
        {
            Caption = 'Channel';
        }
    }
    keys
    {
        key(PK; Channel)
        {
            Clustered = true;
        }
    }
}
