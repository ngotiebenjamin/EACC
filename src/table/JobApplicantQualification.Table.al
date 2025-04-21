table 52203577 "Job Applicant Qualification"
{
    Caption = 'Employee Qualification';
    DataCaptionFields = "Employee No.";
    DrillDownPageID = "Qualified Employees";
    LookupPageID = "Employee Qualifications";

    fields
    {
        field(1; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            NotBlank = true;
        }
        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(3; Level; Text[50])
        {
            Caption = 'Qualification Code';
            TableRelation = "Education Level".Level;

            trigger OnValidate()
            begin
                // Qualification.GET(Level);
                // Description := Qualification.Description;
            end;
        }
        field(4; "From Date"; Date)
        {
            Caption = 'From Date';
        }
        field(5; "To Date"; Date)
        {
            Caption = 'To Date';
        }
        field(6; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = ' ,Internal,External,Previous Position';
            OptionMembers = " ",Internal,External,"Previous Position";
        }
        field(7; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(8; "Institution/Company"; Text[50])
        {
            Caption = 'Institution/Company';
        }
        field(9; Cost; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Cost';
        }
        field(10; "Course Grade"; Text[50])
        {
            Caption = 'Course Grade';
        }
        field(11; "Employee Status"; Option)
        {
            Caption = 'Employee Status';
            Editable = false;
            OptionCaption = 'Active,Inactive,Terminated';
            OptionMembers = Active,Inactive,Terminated;
        }
        field(12; Comment; Boolean)
        {
            CalcFormula = Exist("Human Resource Comment Line" WHERE("Table Name" = CONST("Employee Qualification"),
                                                                     "No." = FIELD("Employee No."),
                                                                     "Table Line No." = FIELD("Line No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Expiration Date"; Date)
        {
            Caption = 'Expiration Date';
        }
        field(14; "Attachement path"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(15; Nature; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Academic,Professional';
            OptionMembers = Academic,Professional;
        }
        field(16; "Currently Working Here"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(17; "Academic Qualification"; Text[150])
        {
            DataClassification = CustomerContent;
            TableRelation = "Academic Qualification".Qualification WHERE(Level = FIELD(Level));
        }
        field(18; "Professional Examiner"; Text[100])
        {
            DataClassification = CustomerContent;
            TableRelation = "Professional Examiners"."Professional Examiner";
        }
        field(19; Sector; Text[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Academic Sectors".Sector;
        }
    }

    keys
    {
        key(Key1; "Employee No.", "Line No.", Level)
        {
        }
        key(Key2; Level)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        if Comment then
            Error(Text000);
    end;

    var
        Text000: Label 'You cannot delete employee qualification information if there are comments associated with it.';
        Qualification: Record Qualification;
        Employee: Record "Job Applications";
}

