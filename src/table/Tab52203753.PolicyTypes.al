table 52203753 "Policy Types"
{
    Caption = 'Policy Types';
    LookupPageId ="Policy Types";
    DrillDownPageId = "Policy Types";
    
    fields
    {
        field(1; "Policy Type"; Code[30])
        {
            Caption = 'Policy Type';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
    }
    keys
    {
        key(PK; "Policy Type")
        {
            Clustered = true;
        }
    }
}
