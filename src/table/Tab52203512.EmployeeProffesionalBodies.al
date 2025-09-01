table 52203512 "Employee Proffesional Bodies"
{
    Caption = 'Employee Profesional bodies';
    DataCaptionFields = "Employee No.";
    DrillDownPageID = "Employee Proffessional Bodies";
    LookupPageID = "Employee Proffessional Bodies";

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
        field(3; "Membership Body"; Code[50])
        {
            
            TableRelation = "Professional Bodies".Code;

            trigger OnValidate()
            begin
                if Prof.Get("Membership Body") then
                    Name := Prof.Name;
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
        field(8; Name; Text[100])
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
        field(13; "Membership No"; Code[50])
        {
            
        }
        field(14;"Membership Category";Text[100])
        {
            Caption = 'Membership Category';
           TableRelation= "Membership Body".Body;
           ValidateTableRelation = false;

            trigger OnValidate()
            begin
              
            end;
        }
        field(15;"Renewal Frequency"; Text[50])
        {
            Caption = 'Renewal Frequency';
      
        }
        field(16;"Renewal Cost"; Decimal)
        {
            Caption = 'Renewal Cost';
            DecimalPlaces = 2;
        }
        field(17;"Document Link"; Text[200])
        {
            Caption = 'Document Link';
            ExtendedDatatype = URL;

            trigger OnValidate()
            begin

            end;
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
        Prof: Record "Professional Bodies";
        Employee: Record Employee;
}

