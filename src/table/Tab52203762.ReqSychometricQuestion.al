table 52203762 "Req Sychometric Question"
{
    Caption = 'Req Sychometric Question';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Requisition No."; Code[20])
        {
            Caption = 'Requisition No.';
        }
        field(2; Question; Text[250])
        {
            Caption = 'Question';
            TableRelation = "Sychometric Question".Question;
        }
    }
    keys
    {
        key(PK; "Requisition No.",Question)
        {
            Clustered = true;
        }
    }
}
