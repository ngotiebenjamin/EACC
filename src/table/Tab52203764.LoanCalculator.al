table 52203764 "Loan Calculator"
{
    Caption = 'Loan Calculator';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "No."; code[20])
        {
            Editable = false;
        }
        field(2; "Employee No"; Code[20])
        {
        }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
}
