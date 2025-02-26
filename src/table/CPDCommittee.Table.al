table 52203467 "CPD Committee"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get("Employee No") then
                    "Employee Name" := Employee."Full Name"
                else
                    "Employee Name" := '';
            end;
        }
        field(2; "Employee Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Created On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(5; "Last Modified By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Last Modified On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Employee No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "Created By" := UserId;
        "Created On" := CreateDateTime(Today, Time);
    end;

    trigger OnModify()
    begin
        "Last Modified By" := UserId;
        "Last Modified On" := CreateDateTime(Today, Time);
    end;

    var
        Employee: Record Employee;
}

