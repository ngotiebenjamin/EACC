table 52203511 "Employee Payroll Scales"
{
    DrillDownPageID = "Employee Payroll Scales";
    LookupPageID = "Employee Payroll Scales";

    fields
    {
        field(1; Scale; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(2; "No. of Employees"; Integer)
        {
            CalcFormula = Count(Employee WHERE("Payroll Scale" = FIELD(Scale)));
            FieldClass = FlowField;
        }
        field(3; "Leave Allowance Amount"; Decimal)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if xRec."Leave Allowance Amount" = Rec."Leave Allowance Amount" then
                    exit;
                Employee.Reset();
                Employee.SetRange(Grade, Rec.Scale);
                if Employee.FindSet then begin
                    repeat
                        if PayrollSalaryCard.Get(Employee."No.") then begin
                            PayrollSalaryCard."Basic Pay" := Rec."Leave Allowance Amount";
                            PayrollSalaryCard.Modify(true);
                        end;
                    until Employee.Next = 0;
                end;
            end;
        }
        field(4; Sequence; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(5; "Notice Period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Probation Notice Period"; DateFormula)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Inpatient Ward Entitlement"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,General,Semi Private,Private';
            OptionMembers = " ",General,"Semi Private",Private;
        }
    }

    keys
    {
        key(Key1; Scale)
        {
        }
        key(Key2; Sequence)
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Scale, Sequence, "Inpatient Ward Entitlement") { }
    }

    var
        Employee: Record Employee;
        PayrollSalaryCard: Record "Payroll Salary Card";
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
}

