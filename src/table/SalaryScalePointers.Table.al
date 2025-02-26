table 52203684 "Salary Scale Pointers"
{

    fields
    {
        field(1; Scale; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; Pointer; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Basic Pay"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(4; Sequence; Integer)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; Scale, Pointer)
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

