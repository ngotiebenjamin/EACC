table 52203433 "Appraisal KRAs"
{

    fields
    {
        field(1; "KRA Code"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "KRA List";

            trigger OnValidate()
            begin
                if KRAList.Get("KRA Code") then
                    "KRA Description" := KRAList."KRA Description";
            end;
        }
        field(2; "KRA Description"; Text[100])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(3; "Weight %"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(4; "KPI's"; Integer)
        {
            CalcFormula = Count("KRA KPI List" WHERE("KRA Code" = FIELD("KRA Code"),
                                                      "Appraisal Code" = FIELD("Appraisal Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; "KPI's Weight %"; Decimal)
        {
            CalcFormula = Sum("KRA KPI List".Weight WHERE("KRA Code" = FIELD("KRA Code"),
                                                           "Appraisal Code" = FIELD("Appraisal Code")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; Validated; Boolean)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(7; "Appraisal Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "KRA Code", "Appraisal Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        KRAList: Record "KRA List";
}

