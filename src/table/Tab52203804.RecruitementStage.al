table 52203804 "Recruitment Stage"
{
    Caption = 'Recruitment Stage';    
   DrillDownPageID = "Recruitment stages";
    LookupPageID = "Recruitment stages";
    fields
    {
        field(1; "Recruitement Stage"; Code[50])
        {
            NotBlank = true;
        }
        field(2; Description; Text[200])
        {
        }
        field(3; "Failed Response Templates"; Code[10])
        {
            TableRelation = "Interaction Template".Code;
        }
        field(4; "Passed Response Templates"; Code[10])
        {
            TableRelation = "Interaction Template".Code;
        }
        field(5; Sequence; Integer)
        {

        }
        field(6; "Initial Stage"; Boolean)
        {
            trigger OnValidate()
            var
                RecStages: Record "Recruitment Stage";
            begin
                if "Initial Stage" = true then begin
                    RecStages.Reset();
                    RecStages.SetRange("Initial Stage", true);
                    if RecStages.FindFirst() and (RecStages."Recruitement Stage" <> "Recruitement Stage") then
                        Error('There can only be one initial Stage. Check Stage %1', RecStages."Recruitement Stage");
                end;
            end;
        }
        field(7; "Final Stage"; Boolean)
        {
            
            trigger OnValidate()
            var
                RecStages: Record "Recruitment Stage";
            begin
                RecStages.Reset();
                RecStages.SetRange("Final Stage", true);
                if RecStages.FindFirst() and (RecStages."Recruitement Stage" <> "Recruitement Stage") then
                    Error('There can only be one final Stage. Check Stage %1', RecStages."Recruitement Stage");
            end;
        }
        field(8; "Is Interview"; Boolean)
        {
            
        }
        field(9; "Is Shortlisting"; Boolean)
        {
            
        }
    }

    keys
    {
        key(Key1; "Recruitement Stage")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

