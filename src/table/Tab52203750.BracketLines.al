table 52203750 "Bracket Lines"
{
    Caption = 'Bracket Lines';
     DrillDownPageID = "Bracket Lines";
    LookupPageID = "Bracket Lines";

    fields
    {
        field(1; "Table Code"; Code[10])
        {
        }
        field(2; "Tax Band"; Code[10])
        {
            NotBlank = true;
        }
        field(3; Description; Text[30])
        {
        }
        
        field(4; "Lower Limit"; Decimal)
        {
        }
        field(5; "Upper Limit"; Decimal)
        {
        }
        field(6; Amount; Decimal)
        {
        }
        field(7; Type; Option)
        {
            OptionMembers = "Percentage","Amount";
            OptionCaption = 'Percentage,Amount';
        }
       
        
        
    }

    keys
    {
        key(Key1; "Tax Band", "Table Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

