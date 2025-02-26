table 52203538 "Grievance Witnesses"
{

    fields
    {
        field(1; "Grievance No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(3; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get("Employee No") then
                    "Employee Name" := Employee."Full Name";
            end;
        }
        field(4; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Grievance No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Employee: Record Employee;
}

