table 52203457 "Competence Categories"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(2; Category; Text[100])
        {
        }
        field(3; "Maximum Weigth"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Staff Category"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Both,Staff,Managers';
            OptionMembers = Both,Staff,Managers;
        }
    }

    keys
    {
        key(Key1; "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

