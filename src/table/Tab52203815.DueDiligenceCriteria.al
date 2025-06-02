table 52203815 "Due Diligence Criteria"
{
    Caption = 'Due Diligence Criteria';
    LookupPageId = "Due Diligence Criteria";
    DrillDownPageId = "Due Diligence Criteria";
    
    fields
    {
        field(1; "Requisition No."; Code[20])
        {
            Caption = 'Requisition No.';
        }
        field(2; Criteria; Text[50])
        {
            Caption = 'Criteria';
        }
    }
    keys
    {
        key(PK; "Requisition No.",Criteria)
        {
            Clustered = true;
        }
    }
}
