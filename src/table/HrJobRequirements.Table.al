table 52203545 "Hr Job Requirements"
{
    Caption = 'HR job requirements';

    fields
    {
        field(1; "Job ID"; Code[50])
        {
            DataClassification = CustomerContent;
            NotBlank = true;
            TableRelation = "HR Jobs"."Job ID";
        }
        field(2; Requirement; Option)
        {
            DataClassification = CustomerContent;
            NotBlank = false;
            OptionCaption = 'Academic,Professional';
            OptionMembers = Academic,Professional;

            trigger OnValidate()
            begin
                "Requirment Description" := Format(Requirement) + ' ' + 'requirement';
            end;
        }
        field(3; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(4; "Requirment Description"; Text[250])
        {
            DataClassification = CustomerContent;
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

