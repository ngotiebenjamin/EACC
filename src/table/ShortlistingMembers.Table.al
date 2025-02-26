table 52203692 "Shortlisting Members"
{

    fields
    {
        field(1; "ShortList No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Commitee No"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Empl.Get("Commitee No") then
                    "Employee Name" := Empl."Full Name";
            end;
        }
        field(3; "Employee Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Invite Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,In Progress,Submitted';
            OptionMembers = New,"In Progress",Submitted;
        }
    }

    keys
    {
        key(Key1; "ShortList No", "Commitee No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Empl: Record Employee;
}

