table 52203543 "Hr Job App  Req Analysis"
{

    fields
    {
        field(1; "Job Applicant No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Profile No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; Requirement; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Requirement Specification"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(5; Score; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(7; Met; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Job Applicant No", "Profile No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        HrJobReq: Record "Hr Job Requirements";
}

