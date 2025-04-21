table 52203583 "Job Req. Specifications"
{
    LookupPageId = "Job Req. Specifications";
    DrillDownPageId = "Job Req. Specifications";

    fields
    {
        field(1; "Job Id"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Requirement Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(3; "Requirement Specifiaction"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(5; Score; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(6; Priority; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'High,Medium,Low';
            OptionMembers = High,Medium,Low;
        }
        field(7; Mandatory; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Yes,No';
            OptionMembers = Yes,No;
        }
        field(8; Nature; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Academic,Professional';
            OptionMembers = Academic,Professional;
        }
        field(9; "Level/Examiner"; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = IF (Nature = CONST(Academic)) "Education Level".Level
            ELSE IF (Nature = CONST(Professional)) "Professional Examiners"."Professional Examiner";
            trigger OnValidate()
            begin
                if Nature = Nature::Academic then
                    "Education Level" := "Level/Examiner";
            end;
        }
        field(10; "Education Level"; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Education Level";


        }
        field(11; "Level/Examiner Description"; Text[150])
        {
            DataClassification = CustomerContent;
            Caption = 'Qualification/Examiner';
            //TableRelation = "Academic Qualification".Qualification WHERE(Level = FIELD("Level/Examiner"));
        }
        field(12;"Qualification Sector";Text[50])
        {
            DataClassification = CustomerContent;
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
        key(Key1; "Job Id", "Requirement Line No", "Line No", Nature)
        {
        }
    }

    fieldgroups
    {
    }
}

