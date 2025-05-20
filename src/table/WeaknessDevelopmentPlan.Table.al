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
            Caption = 'Support Required';
        }
        field(6; "Wekaness Line No."; Integer)
        {
        }
        field(7; "Training Category"; Text[100])
        {
            Caption = 'Support Category';
            TableRelation = "Training Category"."Category Code";
            ValidateTableRelation = false;
            
            //This property is currently not supported
            //TestTableRelation = false;
        }
        field(8; "Proposed Trainer"; Text[250])
        {
            
            //This property is currently not supported
            //TestTableRelation = false;
        }
        field(9; "Training Need Description"; Text[250])
        {
            Caption = 'Description';
        }
        field(10; "Estimated Cost"; Decimal)
        {
            
        }
        field(11; "Training Description"; Text[250])
        {
            
        }
        field(12; "Training Type"; Text[50])
        {
            
        }
        field(13; Course; Text[250])
        {
            
        }
        field(14; "Total Cost"; Decimal)
        {
            CalcFormula = Sum("Training Cost Breakdown".Amount WHERE("Application No" = FIELD("Appraisal No."),
                                                                      "Need Line No" = FIELD("Line No.")));
            FieldClass = FlowField;
        }
        field(15;Responsibility; Text[50])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No."=const(2));
            ValidateTableRelation = false;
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

