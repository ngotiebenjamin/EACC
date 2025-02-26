table 52203561 "Induction Departments"
{

    fields
    {
        field(1; Department; Code[40])
        {
            DataClassification = CustomerContent;
        }
        field(2; Sequence; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(3; HOD; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get(HOD) then
                    "HOD Name" := Employee."Full Name";
            end;
        }
        field(4; "HOD Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(5; "HOD USer Id"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(6; Substitute; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                if Employee.Get(Substitute) then
                    "Substitute Name" := Employee."Full Name";
            end;
        }
        field(7; "Substitute Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Substitte USer Id"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(9; "Created On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(10; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(11; "Last Date Modified"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(12; "Last Modified By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(13; Location; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(5),
                                                          "Dimension Value Type" = CONST(Standard),
                                                          Blocked = CONST(false));
        }
        field(14; "Is Mandatory"; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; Department)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        HrInductionItems.Reset();
        HrInductionItems.SetRange(Department, Rec.Department);
        if HrInductionItems.FindSet then
            HrInductionItems.DeleteAll;
    end;

    var
        Employee: Record Employee;
        HrInductionItems: Record "Hr Induction Items";
}

