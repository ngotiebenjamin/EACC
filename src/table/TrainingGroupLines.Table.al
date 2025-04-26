table 52203723 "Training Group Lines"
{

    fields
    {
        field(1; "Group Training No"; Code[20])
        {
            
        }
        field(2; "Employee No"; Code[20])
        {
            
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get("Employee No") then
                    "Employee Name" := Employee.FullName();
            end;
        }
        field(3; "Employee Name"; Text[70])
        {
            
        }
        field(4; Trainer; Text[50])
        {
            CalcFormula = Lookup("Group Training Header"."Proposed Trainer" WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
        }
        field(5; "Training Mode"; Text[50])
        {
            CalcFormula = Lookup("Group Training Header"."Training Mode" WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
        }
        field(6; "Training Type"; Text[50])
        {
            CalcFormula = Lookup("Group Training Header"."Training Type" WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
            TableRelation = "Training Types"."Type Code";
        }
        field(7; "Training Category"; Text[50])
        {
            CalcFormula = Lookup("Group Training Header"."Training Category" WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
            TableRelation = "Training Category"."Category Code";
        }
        field(8; "Training Need"; Text[200])
        {
            CalcFormula = Lookup("Group Training Header"."Training Need" WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
            TableRelation = "Training Need"."Document No";
        }
        field(10; Institution; Text[100])
        {
            CalcFormula = Lookup("Group Training Header".Institution WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
        }
        field(11; Venue; Text[100])
        {
            CalcFormula = Lookup("Group Training Header".Venue WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
        }
        field(12; "Approved Amount"; Decimal)
        {
            CalcFormula = Sum("Cost Staging Breakdown".Amount WHERE("Application No" = FIELD("Group Training No"),
                                                                     "Employee No" = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(13; "Expected Start Date"; Date)
        {
            CalcFormula = Lookup("Group Training Header"."Expected Start Date" WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
        }
        field(14; "Expected End Date"; Date)
        {
            CalcFormula = Lookup("Group Training Header"."Expected End Date" WHERE("Group Training No" = FIELD("Group Training No")));
            FieldClass = FlowField;
        }
        field(15; Status; Option)
        {  
            OptionCaption = 'New,Applied';
            OptionMembers = New,Applied;
        }
        field(16;"No. of Nominees";Integer)
        {
            fieldclass = FlowField;
            CalcFormula = count("Training Group Lines" WHERE("Group Training No" = FIELD("Group Training No")));
        }
         field(17;"Sent To Plan";Boolean)
        {
            Editable = false;
        }
        field(18;"Plan Line No.";Integer)
        {
            Editable = false;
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

