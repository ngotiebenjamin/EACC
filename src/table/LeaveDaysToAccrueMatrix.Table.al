table 52203605 "Leave Days To Accrue Matrix"
{
    DrillDownPageID = "Leave Days To Accrue Matrix";
    LookupPageID = "Leave Days To Accrue Matrix";

    fields
    {
        field(1; "Leave Type"; Code[30])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee Grade Code"; Code[20])
        {
        }
        field(3; "Grade Description"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Days To Accrue"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(5; "Leave Day Worth"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Days To Assign"; Decimal)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Leave Type", "Employee Grade Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
}

