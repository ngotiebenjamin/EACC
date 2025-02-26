table 52203454 "Clearing Staff"
{

    fields
    {
        field(1; "Employee No"; Code[10])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get("Employee No") then
                    "Employee Name" := Employee."Full Name";
            end;
        }
        field(2; "Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(3; Section; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Lab,ICT,Store,Library,Archives,Assets,Security,Payroll,Personal Account,HOD,Training,Sacco,Human Resources,Deputy Center Director';
            OptionMembers = " ",Lab,ICT,Store,Library,Archives,Assets,Security,Payroll,"Personal Account",HOD,Training,Sacco,"Human Resources","Deputy Center Director";
        }
        field(4; Sequence; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(5; Substitute; Code[30])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No." WHERE(Status = CONST(Active));
        }
    }

    keys
    {
        key(Key1; "Employee No", Section)
        {
        }
    }

    fieldgroups
    {
    }

    var
        Employee: Record Employee;
}

