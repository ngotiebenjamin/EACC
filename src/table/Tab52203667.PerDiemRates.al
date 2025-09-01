table 52203667 "Per Diem Rates"
{
    LookupPageId = "Per Diem Scales LookUp";
    DrillDownPageId = "Per Diem Scales LookUp";
    fields
    {
        field(1; "Job Group"; Code[30])
        {
            Caption = 'Grade';
            TableRelation = "Employee Payroll Scales".Scale;
        }
        field(2; "Transaction Code"; Code[50])
        {

        }
        field(3; "Transaction Name"; Text[30])
        {

        }
        field(4; "Account No"; Code[50])
        {

            TableRelation = "G/L Account"."No.";
        }
        field(5; Taxable; Boolean)
        {

        }
        field(6; "Tax Relief"; Decimal)
        {

        }
        field(7; "Relief Days"; Integer)
        {

        }
        field(8; "Daily Rate"; Decimal)
        {

        }
        field(9; Editable; Boolean)
        {

        }
        field(11; "AHL Deductable"; Boolean)
        {

        }
        field(10; "Tax Code"; code[20])
        {

            TableRelation = "Allowance Tax Set Up";
        }
        field(12; "Is Overseas"; Boolean)
        {

            trigger Onvalidate()
            var
                myInt: Integer;
            begin
                If "Is Overseas" then begin
                    "AHL Deductable" := false;
                    Editable := true;
                end;
            end;
        }
        field(13; Type; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ",Earning,Deduction;
        }
    }

    keys
    {
        key(Key1; "Job Group", "Transaction Code")
        {
        }
    }

    fieldgroups
    {
    }
}

