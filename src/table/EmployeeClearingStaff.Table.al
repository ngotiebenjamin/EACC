table 52203491 "Employee Clearing Staff"
{

    fields
    {
        field(1; "Exit No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Form No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Clearing Employee"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(5; Section; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Lab,ICT,Store,Library,Archives,Assets,Security,Payroll,Personal Account,HOD,Training,Sacco,Human Resources,Deputy Center Director';
            OptionMembers = " ",Lab,ICT,Store,Library,Archives,Assets,Security,Payroll,"Personal Account",HOD,Training,Sacco,"Human Resources","Deputy Center Director";
        }
        field(6; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Pending,Cleared,In Progress';
            OptionMembers = Pending,Cleared,"In Progress";
        }
        field(7; Substitute; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(8; Sequence; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(9; "Clearing Employee Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(10; "Date Cleared"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(11; "Item Worth"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(12; Cleared; Boolean)
        {
            //DataClassification = CustomerContent;
            FieldClass = FlowField;
            CalcFormula = exist("Employee Clearing Staff" where("Exit No" = field("Exit No"), "Employee No" = field("Employee No"), "Clearing Employee" = field("Clearing Employee"), Sequence = field(Sequence), Status = const(Cleared)));
        }
    }

    keys
    {
        key(Key1; "Exit No", "Employee No", "Clearing Employee", Sequence)
        {
        }
    }

    fieldgroups
    {
    }
}

