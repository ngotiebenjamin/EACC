table 52203736 "Weakness Development Plan"
{

    fields
    {
        field(1; "Line No."; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "Appraisal No."; Code[20])
        {
        }
        field(3; "Employee No."; Code[20])
        {
        }
        field(4; "Development Plan"; Text[250])
        {
        }
        field(6; "Wekaness Line No."; Integer)
        {
        }
        field(7; "Training Category"; Text[100])
        {
            DataClassification = CustomerContent;
            //This property is currently not supported
            //TestTableRelation = false;
        }
        field(8; "Proposed Trainer"; Text[250])
        {
            DataClassification = CustomerContent;
            //This property is currently not supported
            //TestTableRelation = false;
        }
        field(9; "Training Need Description"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(10; "Estimated Cost"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(11; "Training Description"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(12; "Training Type"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(13; Course; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(14; "Total Cost"; Decimal)
        {
            CalcFormula = Sum("Training Cost Breakdown".Amount WHERE("Application No" = FIELD("Appraisal No."),
                                                                      "Need Line No" = FIELD("Line No.")));
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Line No.", "Appraisal No.", "Employee No.")
        {
        }
        key(Key2; "Wekaness Line No.")
        {
        }
    }

    fieldgroups
    {
    }
}

