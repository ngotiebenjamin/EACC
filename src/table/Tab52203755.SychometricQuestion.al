table 52203755 "Sychometric Question"
{
    Caption = 'Sychometric Question';
   LookupPageId = "Sychometric Questions";
   DrillDownPageId = "Sychometric Questions";
    
    fields
    {
        field(1; Question; Text[250])
        {
            Caption = 'Question';
        }
        field(2; "Preferred Answer"; Text[200])
        {
            Caption = 'Preferred Answer';
        }
    }
    keys
    {
        key(PK; Question)
        {
            Clustered = true;
        }
    }
}
