table 52203434 "Appraisal Objectives"
{

    fields
    {
        field(1; "KPI Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "KPI Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Created By"; Code[100])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(4; "Created On"; Date)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(5; "Objective Details"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Appraisal Calender"; Code[40])
        {
        }
        field(7; "Appraisal Period"; Text[100])
        {
        }
    }

    keys
    {
        key(Key1; "KPI Code")
        {
        }
    }

    fieldgroups
    {
    }
}

