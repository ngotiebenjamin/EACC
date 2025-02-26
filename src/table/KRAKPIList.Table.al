table 52203594 "KRA KPI List"
{

    fields
    {
        field(1; "KRA Code"; Code[30])
        {
            DataClassification = CustomerContent;
        }
        field(2; "KPI Code"; Code[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "Appraisal Objectives";

            trigger OnValidate()
            begin
                if KPIList.Get("KPI Code") then begin
                    Description := KPIList."KPI Description";
                    Details := KPIList."Objective Details";
                end;
            end;
        }
        field(3; Description; Text[250])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(4; Weight; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(5; "Created By"; Code[100])
        {
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "User Setup";
        }
        field(6; "Created On"; Date)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(7; "Last Updated By"; Code[100])
        {
            DataClassification = CustomerContent;
            Editable = false;
            TableRelation = "User Setup";
        }
        field(8; "Last Updated On"; Date)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(9; "Appraisal Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(10; Details; Text[250])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "KRA Code", "KPI Code", "Appraisal Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        KPIList: Record "Appraisal Objectives";
}

