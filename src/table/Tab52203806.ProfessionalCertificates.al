table 52203806 "Professional Certificate"
{
    Caption = 'Professional Certificates';
    LookupPageId = "Professional Certificates";
    DrillDownPageId = "Professional Certificates";
    
    fields
    {
        field(1; Level; Text[100])
        {
            Caption = 'Level';
            TableRelation = "Professional Level".Level;
        }
        field(2; Certificate; Text[150])
        {
            Caption = 'Certificate';
        }
    }
    keys
    {
        key(PK; Level,Certificate)
        {
            Clustered = true;
        }
    }
}
