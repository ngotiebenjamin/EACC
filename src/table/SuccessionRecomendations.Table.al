table 52203708 "Succession Recomendations"
{
    DrillDownPageID = "Succession Recomendation";
    LookupPageID = "Succession Recomendation";

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(2; Recomendation; Text[50])
        {
        }
        field(3; "Recomendation Description"; Text[50])
        {
        }
        field(4; Percentage; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(5; "Lower Limit"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Upper Limit"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Goes To Interview"; Boolean)
        {
            DataClassification = CustomerContent;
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

