table 52203748 "Training Need Category"
{
    Caption = 'Training Need Category';
    DataClassification = ToBeClassified;
    LookupPageId = "Training Need Categories";
    DrillDownPageId = "Training Need Categories";
    
    fields
    {
        field(1; Category; Code[30])
        {
            Caption = 'Category';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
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
