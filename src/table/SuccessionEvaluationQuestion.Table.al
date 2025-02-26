table 52203707 "Succession Evaluation Question"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(2; Question; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Prefered Answer"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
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

