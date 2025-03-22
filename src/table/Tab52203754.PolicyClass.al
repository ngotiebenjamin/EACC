table 52203754 "Policy Class"
{
    Caption = 'Policy Class';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; Class; Code[30])
        {
            Caption = 'Class';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
    }
    keys
    {
        key(PK; Class)
        {
            Clustered = true;
        }
    }
}
