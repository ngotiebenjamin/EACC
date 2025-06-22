table 52203741 "Employee Certifications"
{

    LookupPageId = "Employee Certifications";
    DrillDownPageId = "Employee Certifications";

    fields
    {
        field(1; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            
        }
        field(2; "Line No."; Integer)
        {
            //  AutoIncrement = true;
            Caption = 'Line No.';
            
        }
        field(3; Qualification; Text[250])
        {
            Caption = 'Qualification';
           
        }
        field(4; "Professional Examiner"; Text[150])
        {
            TableRelation = "Professional Examiners"."Professional Examiner";
        }
        
        field(5; "Date Attained"; Date)
        {
            
        }
         field(6; "Level Achieved"; Text[100])
        {
            Caption ='Level Attained/Achieved'; 
            TableRelation = "Professional Level".Level;
        }
        field(7;"From Date";Date)
        {

        }
        field(8;"To Date";Date)
        {

        }
         field(9;"Attachment path"; Text[200])
        {
            
            ExtendedDatatype = URL;
                trigger onValidate()
            begin
            if "Attachment path" <> ''then
            Attached := True;
            end;
        }
        field(10; Attached; Boolean)
        {
            
        }
        field(11; Specialization; Text[250])
        {
            Caption = 'Specialization';
            
        }
        field(12;Institution; Text[250])
        {
            Caption = 'Institution/Company';
            
        }
        field(13;"Certificate No"; Text[50])
        {
            Caption = 'Certificate No.';
            
        }
        field(14;Ongoing; Boolean)
        {
            Caption = 'Ongoing';
            
        }
      
    }
    keys
    {
        key(PK; "Employee No.", "Line No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        EmployeeCertifications: Record "Employee Certifications";
    begin
        EmployeeCertifications.Reset();
        EmployeeCertifications.SetRange("Employee No.", Rec."Employee No.");
        if EmployeeCertifications.FindLast() then
            "Line No." := EmployeeCertifications."Line No." + 3;
    end;
}
