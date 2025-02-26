table 52203487 "Employee Beneficiaries"
{

    fields
    {
        field(1; "No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(2; "Employee No."; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee;
            //This property is currently not supported
            //TestTableRelation = false;
        }
        field(3; "Full Names"; Text[150])
        {
            DataClassification = CustomerContent;
        }
        field(6; "ID/Birth Certificate No."; Code[25])
        {
            DataClassification = CustomerContent;
            NotBlank = true;
            trigger OnValidate()
            var
                Beneficiaries: Record "Employee Beneficiaries";
            begin
                Beneficiaries.Reset();
                Beneficiaries.SetRange("ID/Birth Certificate No.", Rec."ID/Birth Certificate No.");
                Beneficiaries.SetRange("Employee No.", Rec."Employee No.");
                Beneficiaries.SetFilter("No.", '<>%1', Rec."No.");
                if Beneficiaries.FindFirst() then
                    Error('The ID Is already linked to ' + Beneficiaries."Full Names");
            end;
        }
        field(7; "Date of Birth"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "Date of Birth" = 0D then begin
                    Age := '';
                    exit;
                end;

                if "Date of Birth" > Today then
                    Error('You Cannot use a Future date');

                Age := HRDates.DetermineAge("Date of Birth", Today);
                if Type in [Type::Adult] then begin
                    if CalcDate('18Y', "Date of Birth") > Today then
                        Error('An adult must be 18 years and above');
                end;
            end;
        }
        field(8; "Phone No."; Code[13])
        {
            DataClassification = CustomerContent;
        }
        field(9; "Email Address"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(10; Entitlement; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(11; Relationship; Code[40])
        {
            DataClassification = CustomerContent;
            TableRelation = Relative;
        }
        field(12; Gender; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Male,Female,Unknown';
            OptionMembers = " ",Male,Female,Unknown;
        }
        field(13; Beneficiary; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(14; Percentage; Decimal)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                //     EmployeeBeneficiaries.Reset();
                //     EmployeeBeneficiaries.SetRange("Employee No.", Rec."Employee No.");
                //     if EmployeeBeneficiaries.FindSet then begin
                //         EmployeeBeneficiaries.CalcSums(Percentage);
                //         if (EmployeeBeneficiaries.Percentage) > 100 then // +Rec.Percentage)>100 THEN//-xRec.Percentage)>100 THEN
                //             Error('Total percentage cannot exceed 100');
                //     end;
            end;
        }
        field(15; Comments; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(16; Age; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(17; Type; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Adult,Minor';
            OptionMembers = Adult,Minor;
        }
        field(7001; "Employment Date"; Date)
        {
            CalcFormula = Lookup(Employee."Employment Date" WHERE("No." = FIELD("Employee No.")));
            FieldClass = FlowField;
        }
        field(7002; Grade; Code[10])
        {
            CalcFormula = Lookup(Employee."Payroll Scale" WHERE("No." = FIELD("Employee No.")));
            FieldClass = FlowField;
        }
        field(7003; "Employee Gender"; Enum "Employee Gender")
        {
            CalcFormula = Lookup(Employee.Gender WHERE("No." = FIELD("Employee No.")));
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "No.", "Employee No.")
        {
        }
    }

    fieldgroups
    {
    }

    var
        HRDates: Codeunit "HR Dates";
        EmployeeBeneficiaries: Record "Employee Beneficiaries";
}

