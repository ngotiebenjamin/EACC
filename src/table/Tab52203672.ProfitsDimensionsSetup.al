table 52203672 "Profits Dimensions Setup"
{

    fields
    {
        field(1; "Unit Code"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(2; "Unit Name"; Code[20])
        {
            CaptionClass = '1,2,1';
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2),
                                                          Blocked = CONST(false));
        }
    }

    keys
    {
        key(Key1; "Unit Code")
        {
        }
    }

    fieldgroups
    {
    }
}

