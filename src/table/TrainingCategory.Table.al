table 52203718 "Training Category"
{
    DrillDownPageID = "Training Category";
    LookupPageID = "Training Category";

    fields
    {
        field(1; "Category Code"; Code[20])
        {
            
        }
        field(2; "Category Description"; Text[100])
        {
            
        }
    }

    keys
    {
        key(Key1; "Category Code")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown;"Category Code","Category Description")
        {
         
        }
        fieldgroup(Brick;"Category Code","Category Description")
        {
            
        }
    }
}

