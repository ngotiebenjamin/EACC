table 52203545 "Hr Job Requirements"
{
    Caption = 'HR job requirements';

    fields
    {
        field(1; "Job ID"; Code[50])
        {
            
            NotBlank = true;
            TableRelation = "HR Jobs"."Job ID";
        }
        field(2; Requirement; Option)
        {
            
            NotBlank = false;
            OptionCaption = 'Academic,Professional';
            OptionMembers = Academic,Professional;

            trigger OnValidate()
            begin
                "Requirement Description" := Format(Requirement) + ' ' + 'requirement';
            end;
        }
        field(3; "Line No"; Integer)
        {
            AutoIncrement = true;
            
        }
        field(4; "Requirement Description"; Text[250])
        {
            
        }
    }

    keys
    {
        key(Key1; "Job ID", "Line No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Qualification: Record Qualification;
}

