table 52203520 "Employee Work History"
{
    Caption = 'Employee Work history';
    DataCaptionFields = "Employee No.";
    DrillDownPageID = "Employee Work History";
    LookupPageID = "Employee Work History";

    fields
    {
        field(1; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            NotBlank = true;
            TableRelation = Employee;
            //This property is currently not supported
            //TestTableRelation = false;
        }
        field(2; "Line No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Line No.';
        }
        field(4; "From Date"; Date)
        {
            Caption = 'From Date';

            trigger OnValidate()
            begin
                if "From Date" > Today then
                    Error('You cannot select a future date');
            end;
        }
        field(5; "To Date"; Date)
        {
            Caption = 'To Date';

            trigger OnValidate()
            begin
                if "To Date" > Today then
                    Error('You cannot select a future date');
            end;
        }
        field(7; "Job Description"; Text[200])
        {
            Caption = 'Responsibility';
        }
        field(8; "Institution/Company"; Text[100])
        {
            Caption = 'Institution/Company';
        }
        field(11; "Employee Status"; Enum "Employee Status")
        {
            Caption = 'Employee Status';
            Editable = false;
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
        field(13; "Position Held"; Text[200])
        {

        }
        field(14; "Job Responsibility"; Text[250])
        {

        }
        field(15; "Salary on Leaving"; Decimal)
        {

        }
        field(16; "Reason For Leaving"; Text[200])
        {

        }
        field(17; Comments; Text[200])
        {

        }
        field(18; "Sector"; Text[50])
        {
            Caption = 'Sector';
        }
        field(19; "Currently Working Here"; Boolean)
        {

        }
        field(20; "Allowed To Contact Employer"; Boolean)
        {
            Caption = 'Allowed To Contact Employer';
        }
        field(21; "From Year"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(22; "To Year"; Integer)
        {
            DataClassification = ToBeClassified;
        }

    }

    keys
    {
        key(Key1; "Employee No.", "Line No.")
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
    begin
        Employee.Get("Employee No.");
        "Employee Status" := Employee.Status;
    end;

    var
        Text000: Label 'You cannot delete employee qualification information if there are comments associated with it.';
        Qualification: Record Qualification;
        Employee: Record Employee;
}

