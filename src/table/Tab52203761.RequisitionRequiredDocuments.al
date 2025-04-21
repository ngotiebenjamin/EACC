table 52203761 "Requisition Required Documents"
{
    Caption = 'Requisition Required Documents';
    
    fields
    {
        field(1; "Requisition No."; Code[20])
        {
            Caption = 'Requisition No.';
            TableRelation = "Job Requisition"."Requisition No";
        }
        field(2; Document; Text[100])
        {
            Caption = 'Document';
            TableRelation = "Document Types".Document;
            ValidateTableRelation=false;
        }
    }
    keys
    {
        key(PK; "Requisition No.",Document)
        {
            Clustered = true;
        }
    }
}
