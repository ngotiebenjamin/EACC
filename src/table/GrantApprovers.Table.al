table 52203534 "Grant Approvers"
{

    fields
    {
        field(1; "Emp No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; Level; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Grant Approver,OverView,Line Manager';
            OptionMembers = " ","Grant Approver",OverView,"Supervisor One";
        }
        field(3; Admin; Code[10])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get(Admin) then
                    "Admin Name" := Employee.FullName();
            end;
        }
        field(4; "Admin Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Emp No", Level)
        {
        }
    }

    fieldgroups
    {
    }

    var
        Employee: Record Employee;
}

