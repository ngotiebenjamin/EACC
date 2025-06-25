table 52203812 "Recruitment Document"
{
    Caption = 'Recruitment Document';
    LookupPageId = "Recruitment Documents";
    DrillDownPageId = "Recruitment Documents";
    
    fields
    {
        field(1; Document; Text[50])
        {
            Caption = 'Document';
        }
        field(2; Blocked; Boolean)
        {
            Caption = 'Blocked';
        }
        field(3;Mandatory;Boolean)
        {
            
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
