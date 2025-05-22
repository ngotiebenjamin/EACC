table 52203797 "Requisition Job Requirements"
{
    Caption = 'Requisition Job Requirements';
    
    
    fields
    {
        field(1; "Requisition No."; Code[20])
        {
            Caption = 'Requisition No.';
        }
    field(2; "Job ID"; Code[50])
        {
            
            NotBlank = true;
            TableRelation = "HR Jobs"."Job ID";
        }
        field(3; Requirement; Option)
        {
            
            NotBlank = false;
            OptionCaption = 'Academic,Professional';
            OptionMembers = Academic,Professional;

            trigger OnValidate()
            begin
                "Requirement Description" := Format(Requirement) + ' ' + 'requirement';
            end;
        }
        field(4; "Line No"; Integer)
        {
            AutoIncrement = true;
            
        }
        field(5; "Requirement Description"; Text[250])
        {
            
        }
    }

    keys
    {
        key(Key1; "Requisition No.","Job ID" ,"Line No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Qualification: Record Qualification;
}


