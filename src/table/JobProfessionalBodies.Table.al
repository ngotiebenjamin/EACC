table 52203582 "Job Professional Bodies"
{
    DrillDownPageID = "Education Level";
    LookupPageID = "Education Level";

    fields
    {
        field(1; "Job Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Body Code"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "Professional Bodies".Code;

            trigger OnValidate()
            begin
                if ProfessionalBodies.Get("Body Code") then
                    "Body Description" := ProfessionalBodies.Name
                else
                    "Body Description" := '';
            end;
        }
        field(3; "Body Description"; Text[250])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Job Code", "Body Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        ProfessionalBodies: Record "Professional Bodies";
}

