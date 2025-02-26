table 52203625 "Medical Adjustment Line"
{

    fields
    {
        field(1;"No.";Code[20])
        {
        }
        field(4;"Employee No.";Code[20])
        {
            TableRelation = Employee;

            trigger OnValidate()
            begin
                if Employee.Get("Employee No.") then
                  "Employee Name":=Employee.FullName;
            end;
        }
        field(6;"Processed Date";Date)
        {
        }
        field(7;"Employee Name";Text[30])
        {
            Editable = false;
        }
        field(8;Amount;Decimal)
        {
        }
    }

    keys
    {
        key(Key1;"No.","Employee No.")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Employee: Record Employee;
        LeaveAdjustmentsHeader: Record "Leave Adjustment Header";
        LeaveAdjustmentsDetails: Record "Leave Adjustment Details";
}

