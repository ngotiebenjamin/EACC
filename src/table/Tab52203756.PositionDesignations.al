table 52203756 "Position Designation"
{
    Caption = 'Position Designations';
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
        }
        field(3; "Dimension Value"; Code[20])
        {
            Caption = 'Dimension Value';
            TableRelation = "Dimension Value".Code WHERE("Dimension Code" = field("Dimension Code"), Blocked = const(false));
            trigger OnValidate()
            var
                dimensionValue: Record "Dimension Value";
            begin
                if dimensionValue.Get("Dimension Code", "Dimension Value") then begin
                    Name := dimensionValue.Name;
                end else
                    Name := '';
            end;
        }
        field(4; Name; Text[100])
        {
            Caption = 'Name';
        }
        field(5; Establishment; Integer)
        {
            Caption = 'Establishment';
            trigger OnValidate()
            var
                PositionDimension: Record "Position Dimensions";
                begin
                    if PositionDimension.Get("Job Id", "Dimension Code") then begin
                        if Rec.Establishment > PositionDimension.Establishment then
                        Error('Establishment cannot be greater than what is on the %1', PositionDimension."Dimension Name");
                    end;
                end;
        }
    }
    keys
    {
        key(PK; "Job Id","Dimension Code","Dimension Value")
        {
            Clustered = true;
        }
    }
}
