table 52203665 "Payroll Transaction Jobs"
{
    DrillDownPageID = "Transaction For Jobs";
    LookupPageID = "Transaction For Jobs";

    fields
    {
        field(1; "Transaction Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Job Id"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = "HR Jobs"."Job ID";

            trigger OnValidate()
            begin
                if HRJobs.Get("Job Id") then
                    "Job Description" := HRJobs."Job Description";
            end;
        }
        field(3; "Job Description"; Text[250])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(4; Amount; Decimal)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Transaction Code", "Job Id")
        {
        }
    }

    fieldgroups
    {
    }

    var
        HRJobs: Record "HR Jobs";
}

