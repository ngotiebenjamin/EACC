table 52203798 "Requisition Req Specification"
{
    Caption = 'Requisition Requirement Specification';
    LookupPageId ="Req Requirement Specifications";
    DrillDownPageId = "Req Requirement Specifications";
  fields
    {
        field(1; "Requisition No."; Code[20])
        {
            Caption = 'Requisition No.';
        }
        field(2; "Job Id"; Code[50])
        {
            
        }
        field(3; "Requirement Line No"; Integer)
        {
            
        }
        field(4; "Requirement Specifiaction"; Text[250])
        {
            
        }
        field(5; "Line No"; Integer)
        {
            AutoIncrement = true;
            
        }
        field(6; Score; Decimal)
        {
            
        }
        field(7; Priority; Option)
        {
            
            OptionCaption = 'High,Medium,Low';
            OptionMembers = High,Medium,Low;
        }
        field(8; Mandatory; Option)
        {
            
            OptionCaption = 'Yes,No';
            OptionMembers = Yes,No;
        }
        field(9; Nature; Option)
        {
            
            OptionCaption = 'Academic,Professional';
            OptionMembers = Academic,Professional;
        }
        field(10; "Level/Examiner"; Text[50])
        {
            
            TableRelation = IF (Nature = CONST(Academic)) "Education Level".Level
            ELSE IF (Nature = CONST(Professional)) "Professional Examiners"."Professional Examiner";
            trigger OnValidate()
            begin
                if Nature = Nature::Academic then
                    "Education Level" := "Level/Examiner";
            end;
        }
        field(11; "Education Level"; Text[50])
        {
            
            TableRelation = "Education Level";


        }
        field(12; "Level/Examiner Description"; Text[150])
        {
            
            Caption = 'Qualification/Examiner';
            //TableRelation = "Academic Qualification".Qualification WHERE(Level = FIELD("Level/Examiner"));
        }
        field(13;"Qualification Sector";Text[50])
        {
            
            TableRelation = "Academic Qualification"."Academic Sector" WHERE(Level = FIELD("Level/Examiner"));
            trigger OnValidate()
            var
                AcademicQualification: Record "Academic Qualification";
            begin
                if "Qualification Sector" <> '' then begin
                    AcademicQualification.SetRange("Academic Sector", "Qualification Sector");
                    AcademicQualification.SetRange(Level, "Level/Examiner");
                    if AcademicQualification.FindFirst() then
                        "Level/Examiner Description" := AcademicQualification.Qualification
                    else
                        "Level/Examiner Description" := '';
                end;
            end;
        }
    }

    keys
    {
        key(Key1; "Requisition No.","Job Id", "Requirement Line No", "Line No", Nature)
        {
        }
    }

    fieldgroups
    {
    }
}

