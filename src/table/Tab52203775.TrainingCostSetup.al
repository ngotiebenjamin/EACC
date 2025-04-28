table 52203775 "Training Cost Setup"
{
    Caption = 'Training Cost Setup';
    LookupPageId = "Training Cost Setup";
    DrillDownPageId = "Training Cost Setup";
    
    fields
    {
        field(1; Sponsorship; Enum "Training Sponsorship")
        {
            Caption = 'Sponsorship';
        }
        field(2; Cost; Text[100])
        {
            Caption = 'Cost';
            TableRelation = "Training Cost".Description;
        }
    }
    keys
    {
        key(PK; Sponsorship,Cost)
        {
            Clustered = true;
        }
    }
}
