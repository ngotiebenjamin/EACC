table 52203742 Wards
{
    Caption = 'Wards';
    DataClassification = ToBeClassified;
    LookupPageId =Wards;
    DrillDownPageId =Wards;
    
    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
    }
    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
