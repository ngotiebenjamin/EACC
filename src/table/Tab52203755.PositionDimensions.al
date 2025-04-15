table 52203755 "Position Dimensions"
{
    Caption = 'Position Dimensions';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Job Id"; Code[20])
        {
            Caption = 'Job Id';
            TableRelation = "HR Jobs"."Job ID";
        }
        field(2; "Dimension Code"; Code[20])
        {
            Caption = 'Dimension Code';
            TableRelation = Dimension.Code WHERE(Blocked = const(false));
            trigger OnValidate()
            var
                dimension: Record Dimension;
            begin
                if dimension.Get("Dimension Code") then begin
                    "Dimension Name" := dimension.Name;
                end else
                    "Dimension Name" := '';
            end;
        }
        field(3; "Dimension Name"; Text[100])
        {
            Caption = 'Dimension Name';
        }
        field(4; Establishment; Integer)
        {
            Caption = 'Establishment';
            trigger OnValidate()
            var
            HRJob: Record "HR Jobs";
            begin
                if HRJob.Get("Job Id") then begin
                    if Rec.Establishment > HRJob.Establishment then
                        Error('Establishment cannot be greater than what is on the %1', HRJob."Job Description");
                end;
            end;
        }
    }
    keys
    {
        key(PK; "Job Id","Dimension Code")
        {
            Clustered = true;
        }
    }
}
