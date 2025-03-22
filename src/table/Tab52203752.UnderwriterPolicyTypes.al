table 52203752 "Underwriter Policy Types"
{
    Caption = 'Underwriter Policy Types';
    DataClassification = ToBeClassified;
    LookupPageId = "Underwriter Policy Types";
    DrillDownPageId = "Underwriter Policy Types";
    
    fields
    {
        field(1;"Policy Code"; Code[30])
        {
            Caption = 'Policy Code';
        }
        field(2; Underwriter; Code[20])
        {
            Caption = 'Underwriter';
            TableRelation = Vendor."No.";
        }
        field(3; "Policy Type"; Code[30])
        {
            Caption = 'Policy Type';
            TableRelation = "Policy Types";
            trigger OnValidate()
            var
            PolicyType: Record "Policy Types";
            begin
                if PolicyType.Get("Policy Type") then
                    Description := PolicyType.Description;
            end;
        }
        field(4; Description; Text[100])
        {
            Caption = 'Description';
        }
    }
    keys
    {
        key(PK;"Policy Code", Underwriter)
        {
            Clustered = true;
        }
    }
}
