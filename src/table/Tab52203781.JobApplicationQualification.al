table 52203781 "Job Application Qualification"
{
    Caption = 'Job Application Qualification';
    LookupPageId =  "Application Qualifications";
    DrillDownPageId = "Application Qualifications";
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
            Caption = 'Level';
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
       
        field(11; "Expiration Date"; Date)
        {
            Caption = 'Expiration Date';
        }
        field(12; "Attachment path"; Text[250])
        {
            
        }
        field(13; Nature; Option)
        {
            
            OptionCaption = 'Academic,Professional';
            OptionMembers = Academic,Professional;
        }
        field(14 ;"Currently Working Here"; Boolean)
        {
            
        }
        field(17; "Academic Qualification"; Text[150])
        {
            
            TableRelation = "Academic Qualification".Qualification WHERE(Level = FIELD(Level));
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
          field(22; "Job Application No"; Code[20])
        {
         
        }
        
    }

    keys
    {
        key(Key1;"Job Application No","Job Applicant No", "Line No.")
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
      
    end;

    var
        Text000: Label 'You cannot delete employee qualification information if there are comments associated with it.';
        Qualification: Record Qualification;
        Employee: Record "Job Applications";
}

