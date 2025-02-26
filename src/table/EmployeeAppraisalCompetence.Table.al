table 52203480 "Employee Appraisal Competence"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "Appraisal Code"; Code[20])
        {
        }
        field(3; "Employee Code"; Code[20])
        {
        }
        field(4; Category; Text[250])
        {
        }
        field(5; "Maximum Weigth"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Overal Rating"; Decimal)
        {
            CalcFormula = Sum("Employee Appraisal Behaviour"."Behaviour Score" WHERE("Category Line No" = FIELD("Line No"),
                                                                                      "Appraisal Code" = FIELD("Appraisal Code")));
            FieldClass = FlowField;
        }
        field(7; "Total Weigth"; Decimal)
        {
            CalcFormula = Sum("Employee Appraisal Behaviour".Weight WHERE("Category Line No" = FIELD("Line No"),
                                                                           "Employee No" = FIELD("Employee Code"),
                                                                           "Appraisal Code" = FIELD("Appraisal Code")));
            FieldClass = FlowField;
        }
        field(8; "Mid Year Overall Rating"; Decimal)
        {
            CalcFormula = Sum("Employee Appraisal Behaviour"."Mid Year Score" WHERE("Category Line No" = FIELD("Line No"),
                                                                                     "Appraisal Code" = FIELD("Appraisal Code")));
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Line No", "Appraisal Code", "Employee Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        EmployeeAppraisalBehaviour.Reset();
        EmployeeAppraisalBehaviour.SetRange("Appraisal Code", Rec."Appraisal Code");
        EmployeeAppraisalBehaviour.SetRange("Employee No", Rec."Employee Code");
        EmployeeAppraisalBehaviour.SetRange("Category Line No", Rec."Line No");
        if EmployeeAppraisalBehaviour.FindSet then
            EmployeeAppraisalBehaviour.DeleteAll;
    end;

    var
        EmployeeAppraisalBehaviour: Record "Employee Appraisal Behaviour";
}

