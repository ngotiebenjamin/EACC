table 52203723 "Training Group Lines"
{

    fields
    {
        field(1; "Group No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get("Employee No") then
                    "Employee Name" := Employee."Full Name";
            end;
        }
        field(3; "Employee Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(4; Trainer; Text[50])
        {
            CalcFormula = Lookup("Group Training Header".Trainer WHERE("Group No" = FIELD("Group No")));
            FieldClass = FlowField;
        }
        field(5; "Nature of training"; Text[50])
        {
            CalcFormula = Lookup("Group Training Header"."Nature of training" WHERE("Group No" = FIELD("Group No")));
            FieldClass = FlowField;
        }
        field(6; "Training Type"; Text[50])
        {
            CalcFormula = Lookup("Group Training Header"."Training Type" WHERE("Group No" = FIELD("Group No")));
            FieldClass = FlowField;
            TableRelation = "Training Types"."Type Code";
        }
        field(7; "Training Category"; Text[50])
        {
            CalcFormula = Lookup("Group Training Header"."Training Category" WHERE("Group No" = FIELD("Group No")));
            FieldClass = FlowField;
            TableRelation = "Training Category"."Category Code";
        }
        field(8; "Training Need"; Code[20])
        {
            CalcFormula = Lookup("Group Training Header"."Training Need" WHERE("Group No" = FIELD("Group No")));
            FieldClass = FlowField;
            TableRelation = "Training Need"."Document No";
        }
        field(9; "Training Need Description"; Text[100])
        {
            CalcFormula = Lookup("Group Training Header"."Training Need Description" WHERE("Group No" = FIELD("Group No")));
            FieldClass = FlowField;
        }
        field(10; Institution; Text[100])
        {
            CalcFormula = Lookup("Group Training Header".Institution WHERE("Group No" = FIELD("Group No")));
            FieldClass = FlowField;
        }
        field(11; Venue; Text[100])
        {
            CalcFormula = Lookup("Group Training Header".Venue WHERE("Group No" = FIELD("Group No")));
            FieldClass = FlowField;
        }
        field(12; "Approved Amount"; Decimal)
        {
            CalcFormula = Sum("Cost Staging Breakdown".Amount WHERE("Application No" = FIELD("Group No"),
                                                                     "Employee No" = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(13; "Expected Start Date"; Date)
        {
            CalcFormula = Lookup("Group Training Header"."Expected Start Date" WHERE("Group No" = FIELD("Group No")));
            FieldClass = FlowField;
        }
        field(14; "Expected End Date"; Date)
        {
            CalcFormula = Lookup("Group Training Header"."Expected End Date" WHERE("Group No" = FIELD("Group No")));
            FieldClass = FlowField;
        }
        field(15; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Applied';
            OptionMembers = New,Applied;
        }
    }

    keys
    {
        key(Key1; "Group No", "Employee No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Employee: Record Employee;
}

