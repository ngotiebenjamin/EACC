table 52203767 "Strategic Objective"
{
    Caption = 'Strategic Objectives';
   LookupPageId = "Strategic Objectives";
   DrillDownPageId = "Strategic Objective";
    
    fields
    {
        field(1; "Strategic Objective"; Code[50])
        {
            Caption = 'Strategic Objective';
        }
        field(2; Description; Text[200])
        {
            Caption = 'Description';
        }
        field(3; Outline; Text[2048])
        {
            Caption = 'Outline';
        }
    }
    keys
    {
        key(PK; "Strategic Objective")
        {
            Clustered = true;
        }
    }
    fieldgroups{
        fieldgroup(Brick;
            "Strategic Objective",
            Description,
            Outline)
        {
            Caption = 'Brick';
        }
        fieldgroup(Dropdown;
            "Strategic Objective",
            Description,Outline)
        {
            Caption = 'Dropdown';
        }
    }
}
