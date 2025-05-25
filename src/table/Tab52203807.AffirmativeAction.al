table 52203807 "Affirmative Action"
{
    Caption = 'Affirmative Action';
    LookupPageId ="Affirmative Actions";
    DrillDownPageId = "Affirmative Actions";
    
    fields
    {
        field(1; "Affirmative Action"; Text[100])
        {
            Caption = 'Affirmative Action';
        }
        field(2; "Type"; Enum "Affirmative Action Type")
        {
        }
    }
    keys
    {
        key(PK; "Affirmative Action")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Affirmative Action", "Type")
        {
            Caption = 'Drop Down';
        }
        fieldgroup(Brick; "Affirmative Action", "Type")
        {
            Caption = 'Brick';
        }
       
    }
}
