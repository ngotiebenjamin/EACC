table 52203677 "Report Receivers"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                Employee.Get("Employee No");
                "Employee Name" := Employee."Full Name";
                "E-mail" := Employee."Company E-Mail";
            end;
        }
        field(2; "Employee Name"; Text[70])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(3; "E-mail"; Text[70])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(4; "Recepient Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Receiver,CC';
            OptionMembers = " ",Receiver,CC;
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

    var
        Employee: Record Employee;
}

