table 52203451 "Cases List"
{
    DrillDownPageID = "Cases Type List";
    LookupPageID = "Cases Type List";

    fields
    {
        field(1; "Case Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Case Desription"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Case Category"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Cases Category"."Category Code";
        }
    }

    keys
    {
        key(Key1; "Case Code")
        {
        }
    }

    fieldgroups
    {
    }
}

