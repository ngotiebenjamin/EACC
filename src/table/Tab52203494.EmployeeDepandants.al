table 52203494 "Employee Depandants"
{
    Caption = 'Employee Dependants';
    LookupPageId = "Employee Depandants";
    DrillDownPageId = "Employee Depandants";
    fields
    {
        field(1; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(2; "Employee No."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee;
            trigger OnValidate()
            var
                Emp: Record Employee;
            begin
                if Emp.Get("Employee No.") then begin
                    if Staff then begin
                        "Full Name" := Emp.FullName();
                        "ID/Birth Certificate No." := Emp."National ID";
                        "Date of Birth" := Emp."Birth Date";
                    end;
                end;
            end;
        }
        field(3; "Full Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(5; "ID/Birth Certificate No."; Code[25])
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                Employee.Reset();
                Employee.SetRange("National ID", "ID/Birth Certificate No.");
                Employee.SetRange(Status, Employee.Status::Active);
                if Employee.FindFirst() then
                    Error('This is an employee in the organization');


                EmployeeDepandants.Reset();
                EmployeeDepandants.SetRange("ID/Birth Certificate No.", Rec."ID/Birth Certificate No.");
                if EmployeeDepandants.FindFirst() then
                    Error('This certificate has been used by emp no. %1', EmployeeDepandants."Employee No.");
            end;
        }
        field(6; "Date of Birth"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                CheckAgeLimit: Boolean;
            begin
                if "Date of Birth" = 0D then begin
                    Age := '';
                    exit;
                end;
                if "Date of Birth" > Today then
                    Error('You cannot select a future date');
                Age := HRDates.DetermineAge("Date of Birth", Today);
                TESTFIELD(Relationship);
                Relative.Get(Relationship);
                if Relative.Spouse then begin
                    if CalcDate('-18Y', Today) < "Date of Birth" then
                        Error('The Spouse is Less than 18 Years');
                end;
                CheckAgeLimit := (Relative."Exempt Age Limit" = false);
                if Rec."Is Student" then
                    CheckAgeLimit := false;
                //Message('Check Age %1', CheckAgeLimit);
                if CheckAgeLimit then begin
                    HumanResourcesSetup.Get;
                    HumanResourcesSetup.TestField("Dependant Age Limit");
                    //Message('Checking %1', CalcDate(HumanResourcesSetup."Dependant Age Limit", "Date of Birth"));
                    if CalcDate(HumanResourcesSetup."Dependant Age Limit", "Date of Birth") < Today then
                        Error('This individual is past the dependant age limit');
                end;
            end;
        }
        field(7; Age; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(8; Relationship; Code[40])
        {
            DataClassification = CustomerContent;
            TableRelation = Relative WHERE("For Dependant" = CONST(true));
        }
        field(9; Gender; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Male,Female,Unknown';
            OptionMembers = " ",Male,Female,Unknown;
        }
        field(10; "Is Student"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(11; "Principal Medical Card"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Dependant Medical Card"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Scheme Category"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Medical Scheme Categories".Category;
            trigger OnValidate()
            var
                myInt: Integer;
                MedicalSchemeCat: Record "Medical Scheme Categories";
            begin
                if MedicalSchemeCat.Get("Scheme Category") then begin
                    "Scheme Category Name" := MedicalSchemeCat.Description;
                    "Scheme Code" := MedicalSchemeCat."Scheme Code";
                    Validate("Scheme Code");
                end;
            end;
        }
        field(14; "Scheme Category Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Scheme Code"; Code[20])
        {
            DataClassification = ToBeClassified;
            trigger OnValidate()
            var
                MedicalSchemeRec: Record "Medical Scheme";
            begin
                if MedicalSchemeRec.Get("Scheme Code") then begin
                    "Scheme Name" := MedicalSchemeRec."Scheme Name";
                    "Scheme Start Date" := MedicalSchemeRec."Start Date";
                    "Scheme End Date" := MedicalSchemeRec."End Date";
                end;
            end;
        }
        field(16; "Scheme Name"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Scheme Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Scheme End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Date Joined"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7000; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Active,Inactive';
            OptionMembers = Active,Inactive;
        }
        field(7001; "Employment Date"; Date)
        {
            CalcFormula = Lookup(Employee."Employment Date" WHERE("No." = FIELD("Employee No.")));
            FieldClass = FlowField;
        }
        field(7002; Staff; Boolean)
        {
            trigger OnValidate()
            begin
                Validate("Employee No.");
            end;
        }
        field(7003; Ward; Code[20])
        {
            TableRelation = Wards;
        }
    }

    keys
    {
        key(Key1; "Line No.", "Employee No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        EmployeeDepandants.Reset();
        EmployeeDepandants.SetRange("Employee No.", Rec."Employee No.");
        if EmployeeDepandants.FindSet then
            if EmployeeDepandants.Count > 5 then
                Error('You cannot insert more than 5 Lines');
    end;

    var
        HRDates: Codeunit "HR Dates";
        HumanResourcesSetup: Record "Human Resources Setup";
        Relative: Record Relative;
        Employee: Record Employee;
        EmployeeDepandants: Record "Employee Depandants";
}

