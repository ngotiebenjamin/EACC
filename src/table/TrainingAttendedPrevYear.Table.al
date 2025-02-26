table 52203715 "Training Attended Prev. Year"
{

    fields
    {
        field(1; "Appraisal Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee Code"; Code[30])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Training Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Training Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(6; Helpful; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Lesson Learnt"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Why was it not Helpfull"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(9; "Another Atempt"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(10; "Line No"; Integer)
        {
            DataClassification = CustomerContent;
            AutoIncrement = true;
        }
        field(11; "Supervisor Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Appraisal Code", "Employee Code", "Line No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin

        if EmployeesHR.Get("Employee Code") then begin
            "Employee Name" := EmployeesHR."Full Name";
        end;
    end;

    var
        EmployeesHR: Record Employee;
}

