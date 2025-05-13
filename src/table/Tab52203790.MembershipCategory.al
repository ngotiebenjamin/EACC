table 52203790 "Membership Category"
{
    Caption = 'Membership Category';
    LookupPageId = "Membership Categories";
    DrillDownPageId = "Membership Categories";
    
    fields
    {
        field(1; Category; Text[100])
        {
            Caption = 'Category';
        }
    }
    keys
    {
        key(PK; Category)
        {
            Clustered = true;
        }
    }
}
