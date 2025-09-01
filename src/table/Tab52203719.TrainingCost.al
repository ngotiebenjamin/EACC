table 52203719 "Training Cost"
{
    DrillDownPageID = "Training Costs";
    LookupPageID = "Training Costs";

    fields
    {
        field(1; Description; Text[100])
        {
            
        }
        field(2;"G/L Account No."; Code[20])
        {
            
            TableRelation = "G/L Account"."No.";
        }
        field(3;"Cost Type"; Enum "Training Cost Type")
        {
            
        }   
    }

    keys
    {
        key(Key1; Description)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown;Description)
        {}
        fieldgroup(Brick;Description)
        {}
    }
}

