table 52203569 "Interviewing Members"
{

    fields
    {
        field(1; "Interview No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Commitee No"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get("Commitee No") then
                    "Employee Name" := Employee."Full Name";
            end;
        }
        field(3; "Employee Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(4; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,In Progress,Submited';
            OptionMembers = New,"In Progress",Submited;
        }
    }

    keys
    {
        key(Key1; "Interview No", "Commitee No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Employee: Record Employee;
}

