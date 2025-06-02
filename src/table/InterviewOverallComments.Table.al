table 52203571 "Interview Overall Comments"
{

    fields
    {
        field(1; "Application No"; Code[10])
        {
            
        }
        field(2; "Member No"; Code[10])
        {
            
        }
        field(3; Comments; Text[30])
        {
            
        }
        field(4; "Line No"; Integer)
        {
            AutoIncrement = true;
            
        }
    }

    keys
    {
        key(Key1; "Application No", "Member No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

