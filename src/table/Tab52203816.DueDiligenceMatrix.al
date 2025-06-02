table 52203816 "Due Diligence Matrix"
{
    Caption = 'Due Diligence Matrix';
    LookupPageId = "Due Diligence Details";
    DrillDownPageId = "Due Diligence Details";
    
    fields
    {
        field(1; "Requisition No."; Code[20])
        {
            Caption = 'Requisition No.';
        }
        field(2; "Job Application No."; Code[20])
        {
            Caption = 'Job Application No.';
        }
        field(3; Criteria; Text[50])
        {
            Caption = 'Criteria';
            TableRelation = "Due Diligence Criteria".Criteria where("Requisition No." = field("Requisition No."));
        }
        field(4; Status; Option)
        {
            Caption = 'Status';
            OptionMembers = New,Passed,Failed,Nullified;
        }
    }
    keys
    {
        key(PK; "Requisition No.","Job Application No.",Criteria)
        {
            Clustered = true;
        }
    }
}
