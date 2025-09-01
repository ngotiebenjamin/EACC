table 52203810 "Interview Question Category"
{
    Caption = 'Interview Question Category';
    // LookupPageId ="Interview Question Categories";
    // DrillDownPageId = "Interview Question Categories";
    fields
    {
        field(1; Category; Text[50])
        {
            Caption = 'Category';
        }
        field(2; "Maximum Score"; Decimal)
        {
        }
    }
    keys
    {
        key(PK; Category)
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(Brick;Category, "Maximum Score")
        {
            Caption = 'Brick';
        }
        fieldgroup(Dropdown;Category, "Maximum Score")
        {
            Caption = 'Dropdown';
        }
    }
}
