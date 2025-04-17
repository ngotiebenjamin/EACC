table 52203524 "Exit Clearance Form"
{

    fields
    {
        field(1; "Form No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Exit No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Employee Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Global Dimension 1 Code"; Code[100])
        {
            CalcFormula = Lookup(Employee."Division Name" WHERE("No." = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(6; "Global Dimension 2 Code"; Code[100])
        {
            CalcFormula = Lookup(Employee."Department Name" WHERE("No." = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(7; "Global Dimension 3 Code"; Code[100])
        {
            CalcFormula = Lookup(Employee."Division Name" WHERE("No." = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(8; "Global Dimension 4 Code"; Code[100])
        {
            CalcFormula = Lookup(Employee."Unit Name" WHERE("No." = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(9; "Created On"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(10; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(11; "Action ID"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Lab,ICT,Store,Library,Archives,Assets,Security,Payroll,Personal Account,HOD,Training,Sacco,Human Resources,Deputy Center Director';
            OptionMembers = " ",Lab,ICT,Store,Library,Archives,Assets,Security,Payroll,"Personal Account",HOD,Training,Sacco,"Human Resources","Deputy Center Director";
        }
        field(12; "Responsible Employee"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(13; "Ict Unpaid"; Decimal)
        {
            CalcFormula = Sum("ICT Exit Form"."Item Worth" WHERE("Employee no" = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(14; "Library Unpaid"; Decimal)
        {
            CalcFormula = Sum("Library Exit Form"."Book Worth" WHERE("Employee no" = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(15; "Lab Unpaid"; Decimal)
        {
            CalcFormula = Sum("Lab Exit Form".Number WHERE("Employee no" = FIELD("Employee No"),
                                                            Returned = CONST(No)));
            FieldClass = FlowField;
        }
        field(16; "Security Uncleared Item"; Decimal)
        {
            CalcFormula = Sum("Security Exit Form"."Item Worth" WHERE("Employee no" = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(17; "Payroll Uncleared Items"; Decimal)
        {
            CalcFormula = Sum("Payroll  Exit Form"."Item Worth" WHERE("Employee no" = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(18; "Personal Account Uncleared"; Decimal)
        {
            CalcFormula = Sum("Personal Account  Exit Form"."Item Worth" WHERE("Employee no" = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(19; "Archives Uncleared Items"; Decimal)
        {
            CalcFormula = Sum("Archives Exit Form"."Item Worth" WHERE("Employee no" = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(20; "Clearing Employee"; Code[30])
        {
            DataClassification = CustomerContent;
        }
        field(21; "Training Dues"; Decimal)
        {
            CalcFormula = Sum("Training Exit Form"."Item Worth" WHERE("Employee no" = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(22; "HOD Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(23; "ED Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(24; "HR Comments"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(25; "Date of Exit"; Date)
        {
            CalcFormula = Lookup("Employee Exit"."Date of Exit" WHERE("Exit No" = FIELD("Exit No")));
            FieldClass = FlowField;
        }
        field(26; "Contract End Date"; Date)
        {
            CalcFormula = Lookup("Employee Contract Details"."Contract End Date" WHERE("Employee No" = FIELD("Employee No"),
                                                                                        "Contract Status" = CONST(Active)));
            FieldClass = FlowField;
        }
        field(27; "Line Manager"; Text[70])
        {
            CalcFormula = Lookup(Employee."Line Manager Name" WHERE("No." = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(28; "Overview Manager"; Text[70])
        {
            CalcFormula = Lookup(Employee."Overview Manager Name" WHERE("No." = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(29; Location; Code[50])
        {
            CalcFormula = Lookup(Employee."Global Dimension 5 Code" WHERE("No." = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(30; "Job Title"; Text[100])
        {
            CalcFormula = Lookup(Employee."Job Description" WHERE("No." = FIELD("Employee No")));
            FieldClass = FlowField;
        }
        field(31; Cleared; Boolean)
        {
            CalcFormula = -Exist("Employee Clearing Staff" WHERE("Form No" = FIELD("Form No"),
                                                                  Status = FILTER(<>"In Progress"|<>Pending)));
            // CalcFormula = min("Employee Clearing Staff".Cleared WHERE("Form No" = FIELD("Form No")));
             FieldClass = FlowField;
        }
        field(32; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Active,Nullified';
            OptionMembers = Active,Nullified;
        }
    }

    keys
    {
        key(Key1; "Form No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        EmployeeClearingStaff.Reset();
        EmployeeClearingStaff.SetRange("Exit No", Rec."Exit No");
        if EmployeeClearingStaff.FindSet then
            EmployeeClearingStaff.DeleteAll;

        LabExitForm.Reset();
        LabExitForm.SetRange("Exit no", Rec."Exit No");
        if LabExitForm.FindSet then
            EmployeeClearingStaff.DeleteAll;
    end;

    var
        EmployeeClearingStaff: Record "Employee Clearing Staff";
        LabExitForm: Record "Lab Exit Form";
}

