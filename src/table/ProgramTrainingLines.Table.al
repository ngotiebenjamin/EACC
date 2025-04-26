table 52203674 "Program Training Lines"
{

    fields
    {
        field(1; "Group Training No"; Code[20])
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
                    "Employee Name" := Employee.FullName();
            end;
        }
        field(3; "Employee Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(4; Trainer; Text[50])
        {
            CalcFormula = Lookup("Program Training Header".Trainer WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
        }
        field(5; "Nature of training"; Text[50])
        {
            CalcFormula = Lookup("Program Training Header"."Nature of training" WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
        }
        field(6; "Training Type"; Text[50])
        {
            CalcFormula = Lookup("Program Training Header"."Training Type" WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
            TableRelation = "Training Types"."Type Code";
        }
        field(7; "Training Category"; Text[50])
        {
            CalcFormula = Lookup("Program Training Header"."Training Category" WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
            TableRelation = "Training Category"."Category Code";
        }
        field(8; "Training Need"; Code[20])
        {
            CalcFormula = Lookup("Program Training Header"."Training Need" WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
            TableRelation = "Training Need"."Document No";
        }
        field(9; "Training Need Description"; Text[100])
        {
            CalcFormula = Lookup("Program Training Header"."Training Need Description" WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
        }
        field(10; Institution; Text[100])
        {
            CalcFormula = Lookup("Program Training Header".Institution WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
        }
        field(11; Venue; Text[100])
        {
            CalcFormula = Lookup("Program Training Header".Venue WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
        }
        field(12; "Approved Amount"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(13; "Expected Start Date"; Date)
        {
            CalcFormula = Lookup("Program Training Header"."Expected Start Date" WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
        }
        field(14; "Expected End Date"; Date)
        {
            CalcFormula = Lookup("Program Training Header"."Expected End Date" WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
        }
        field(15; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Applied';
            OptionMembers = New,Applied;
        }
        field(16; "Approved Cost"; Decimal)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Group Training No", "Employee No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Employee: Record Employee;
}

