tableextension 52203429 "Employee Qualification Ext" extends "Employee Qualification"
{
    fields
    {
        field(500014; Specialization; Text[100])
        {
            
        }
        field(500015; Nature; Option)
        {
            
            OptionCaption = 'Academic,Professional';
            OptionMembers = Academic,Professional;
        }
        field(500016; Level; Text[50])
        {
            
            TableRelation = IF (Nature = CONST(Academic)) "Education Level".Level;
        }
        field(500017; "Academic Qualification"; Text[50])
        {
            
            TableRelation = "Academic Qualification".Qualification WHERE(Level = FIELD(Level));
            ValidateTableRelation = false;
            trigger OnValidate()
            begin
                if Rec."Academic Qualification" <> '' then begin
                    Qualification.Reset();
                    Qualification.SetRange(Qualification, Rec."Academic Qualification");
                    if not Qualification.FindFirst() then begin
                        Qualification.Init();
                        Qualification.Qualification := Rec."Academic Qualification";
                        Qualification.Level := Rec.Level;
                        Qualification.Insert(true);
                    end;
                end;
            end;
           
        }
        field(500018; "Level/Examiner Description"; Text[250])
        {
            
        }
        field(500019;"Attachment path"; Text[250])
        {
            
        }
        field(500020;"Professional Examiner"; Text[100])
        {
            
            TableRelation = "Professional Examiners"."Professional Examiner";
        }
        field(500021; Sector; Text[50])
        {
            
            TableRelation = "Academic Sectors".Sector;
        }
        field(500022; Attainment; Text[50])
        {
            TableRelation = "Academic Grade".Grade WHERE(Level = FIELD(Level));
        }
        field(500023;Ongoing; Boolean)
        {
            Caption = 'Ongoing';
           
        }
        field(500024;"Certificate No."; Text[50])
        {
            Caption = 'Certificate No.';
        }
    }
    var
        Qualification: Record "Academic Qualification";
}

