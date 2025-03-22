table 52203465 "Bracket Table"
{
     Caption = 'Bracket Table';
    LookupPageId = "Bracket Tables";
    DrillDownPageID = "Bracket Tables";
    fields
    {
        field(1; "Table Code"; Code[10])
        {
            Caption = 'Table Code';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(3; Base; Option)
        {
            OptionMembers = "Gross Pay","Regular Pay","Net Pay","Taxable Pay","Basic Pay";
        }
    }
    keys
    {
        key(PK; "Table Code")
        {
            Clustered = true;
        }
    }
}
