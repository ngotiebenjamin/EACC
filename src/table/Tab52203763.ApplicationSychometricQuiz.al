table 52203763 "Application Sychometric Quiz"
{
    Caption = 'Application psychometric Quiz';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Job Application No."; Code[20])
        {
            Caption = 'Job Application No.';
            trigger OnValidate()
            var
                JobApplication: Record "Job Applications";
            begin
                JobApplication.Reset();
                JobApplication.SetRange("No.",Rec."Job Application No.");
                if JobApplication.FindFirst() then
                Rec."Requisition No." := JobApplication."Requisition No";

            end;
        }
        field(2; Question; Text[250])
        {
            Caption = 'Question';
            TableRelation = "Req Sychometric Question".Question where("Requisition No." = field("Requisition No."));
        }
        field(3; Answer; Text[200])
        {
            Caption = 'Answer';
            // TableRelation = "Sychometric Question Answer".Answer where(Question = field(Question));
            
        }
        field(4;"Requisition No.";Code[20])
        {
            Caption = 'Requisition No.';
            
        }
    }
    keys
    {
        key(PK; "Job Application No.",Question)
        {
            Clustered = true;
        }
    }
}
