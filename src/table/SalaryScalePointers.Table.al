table 52203684 "Salary Scale Pointers"
{
    LookupPageId = "Salary Scale Pointers";
    DrillDownPageId = "Salary Scale Pointers";
    fields
    {
        field(1; Scale; Code[20])
        {
            
        }
        field(2; Step; Code[20])
        {
            
        }
        field(3; "Basic Pay"; Decimal)
        {
            
        }
        field(4; Sequence; Integer)
        {
            
        }
        field(5;"Employee Posting group"; Code[20])
        {
            Caption ='Employee Category';
            TableRelation = "Employee Posting Group";
        }
    }

    keys
    {
        key(Key1; Scale, Step,"Employee Posting group")
        {
        }
        key(Key2; Sequence)
        {
        }
    }

    fieldgroups
    {
    }
}

