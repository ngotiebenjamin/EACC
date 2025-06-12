table 52203817 "Academic Institution"
{
    Caption = 'Academic Institution';
   LookupPageId = "Academic Institutions";
   DrillDownPageId = "Academic Institutions";
    
    fields
    {
        field(1;"Entry No."; Integer)
        {
            AutoIncrement = true;
        }
        field(2; Institution; Text[100])
        {
            Caption = 'Institution';
        }
    }
    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Inst; Institution)
        {
            // Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(Brick; Institution)
        {
            Caption = 'Institution';
        }
        fieldgroup(DropDown; Institution)
        {
            Caption = 'Institution';
        }
    }
}
