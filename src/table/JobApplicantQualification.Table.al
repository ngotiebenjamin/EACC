table 52203577 "Job Applicant Qualification"
{
    Caption = 'Job Applicant Qualification';
    DataCaptionFields = "Job Applicant No";
    DrillDownPageID = "Qualified Employees";
    LookupPageID = "Employee Qualifications";

    fields
    {
        field(1; "Job Applicant No"; Code[20])
        {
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
            trigger OnValidate()
            begin
                if "To Date" <> 0D then
                if "From Date" > "To Date" then
                    Error('The "From Date" must be less than the "To Date".');
                if "From Date" <> 0D then
                if "From Date" > Today() then
                    Error('The "From Date" must be less than or equal to today.');
            end;
        }
        field(5; "To Date"; Date)
        {
            Caption = 'To Date';
            trigger OnValidate()
            begin
                if "From Date" <> 0D then
                if "From Date" > "To Date" then
                    Error('The "To Date" must be greater than the "From Date".');
                // if "To Date" > Today() then
                //     Error('The "To Date" must be less than or equal to today.');
            end;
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
        field(8; Institution; Text[100])
        {
            Caption = 'Institution';
            TableRelation = "Academic Institution".Institution;
            ValidateTableRelation = false; // Allow empty Institution
            trigger OnValidate()
            var
                AcademicInstitution: Record "Academic Institution";
                AcademicInstitutionb: Record "Academic Institution";
            begin
                if Rec.Institution <> '' then begin
                    AcademicInstitution.Reset();
                    AcademicInstitution.SetRange(Institution, Rec.Institution);
                    IF not AcademicInstitution.FindFirst() then begin
                        AcademicInstitutionb.Init();
                        AcademicInstitutionb.Institution := Rec.Institution;
                        AcademicInstitutionb.Insert(true);
                    end;
                end;
            end;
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
                                                                     "No." = FIELD("Job Applicant No"),
                                                                     "Table Line No." = FIELD("Line No.")));
            Caption = 'Comment';
            Editable = false;
            FieldClass = FlowField;
        }
        field(13; "Expiration Date"; Date)
        {
            Caption = 'Expiration Date';
        }
        field(14; "Attachment path"; Text[250])
        {
            ExtendedDatatype = URL;
        }
        field(15; Nature; Option)
        {
            
            OptionCaption = 'Academic,Professional';
            OptionMembers = Academic,Professional;
        }
        field(16; "Currently Working Here"; Boolean)
        {
            
        }
        field(17; "Academic Qualification"; Text[150])
        {
            Caption = 'Course/Program';
            TableRelation = "Academic Qualification".Qualification WHERE(Level = FIELD(Level));
            ValidateTableRelation = false; // Allow empty Academic Qualification
            trigger OnValidate()
            var
                AcademicQualification: Record "Academic Qualification";
                AcademicQualificationb: Record "Academic Qualification";
            begin
                if Rec."Academic Qualification" <> '' then begin
                    AcademicQualification.Reset();
                    AcademicQualification.SetRange(Level, Rec.Level);
                    AcademicQualification.SetRange(Qualification, Rec."Academic Qualification");
                    IF not AcademicQualification.FindFirst() then begin
                        AcademicQualificationb.Init();
                        AcademicQualificationb.Qualification := Rec."Academic Qualification";
                        AcademicQualificationb.Level := Rec.Level;
                        AcademicQualificationb.Insert(true);
                    end;
                end;
            end;
        }
        field(18; "Professional Examiner"; Text[100])
        {
            
            TableRelation = "Professional Examiners"."Professional Examiner";
        }
        field(19; Sector; Text[50])
        {
            
            TableRelation = "Academic Sectors".Sector;
        }
        field(20;Attainment; Text[50])
        {
            TableRelation = "Academic Grade".Grade where(Level = FIELD(Level));
        }
        field(21;Specialization; Text[150])
        {

        }
        field(22;Ongoing; Boolean)
        {
            Caption = 'Ongoing';
            trigger OnValidate()
            begin
                if Rec.Ongoing then
                    Rec."To Date" := 0D; // Clear "To Date" if ongoing
            end;
        }
        field(23;"Certificate No."; Code[50])
        {
            Caption = 'Certificate No.';
        }
    }

    keys
    {
        key(Key1;"Job Applicant No", "Line No.")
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

    trigger OnInsert()
    var
    Qualification: Record "Job Applicant Qualification";
    begin
        Qualification.Reset();
        Qualification.SetRange("Job Applicant No", Rec."Job Applicant No");
        if Qualification.FindLast() then
            Rec."Line No." := Qualification."Line No." + 1
        else
            Rec."Line No." := 1;
    end;

    var
        Text000: Label 'You cannot delete employee qualification information if there are comments associated with it.';
        Qualification: Record Qualification;
        Employee: Record "Job Applications";
}

