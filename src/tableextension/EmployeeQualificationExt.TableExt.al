tableextension 52203429 "Employee Qualification Ext" extends "Employee Qualification"
{
    fields
    {
        field(500014; Specialization; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(500015; Nature; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Academic,Professional';
            OptionMembers = Academic,Professional;
        }
        field(500016; "Level/Examiner"; Text[100])
        {
            DataClassification = CustomerContent;
            TableRelation = IF (Nature = CONST(Academic)) "Education Level".Level
            ELSE
            IF (Nature = CONST(Professional)) "Professional Examiners"."Professional Examiner";
        }
        field(500017; "Education Level"; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Academic Qualification".Qualification WHERE(Level = FIELD("Level/Examiner"));

            trigger OnValidate()
            begin
                "Level/Examiner Description" := "Education Level";
            end;
        }
        field(500018; "Level/Examiner Description"; Text[250])
        {
            DataClassification = CustomerContent;
        }
    }
}

