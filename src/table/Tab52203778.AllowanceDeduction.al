table 52203778 "Allowance Deduction"
{
    Caption = 'Allowance Deduction';
    LookupPageId = "Allowance Deductions";
    DrillDownPageId = "Allowance Deductions";

    fields
    {
        field(1; "Request No."; Code[20])
        {
            Caption = 'Request No.';
        }
        field(2; "Employee No"; Code[20])
        {
            Caption = 'Employee No';
        }
        field(3; "PD Transaction Code"; Code[20])
        {
            Caption = 'Allowance Code';
        }
        field(4; "Transaction Code"; Code[20])
        {
            Caption = 'Transaction Code';
            TableRelation = "Allowance Deduction Setup"."Transaction Code" where(Allowance = field("PD Transaction Code"));
            trigger OnValidate()
            var
                AllowanceTaxSetUp: Record "Allowance Tax Set Up";
            begin
                if AllowanceTaxSetUp.Get("Transaction Code") then begin
                    Rate := AllowanceTaxSetUp."Tax Percentage";
                    "Reduces Tax" := AllowanceTaxSetUp."Reduces Tax";
                    Tax := AllowanceTaxSetUp.Tax;
                end else begin
                    Rate := 0;
                    Amount := 0;
                    "Reduces Tax" := false;
                    Tax := false;
                end;
            end;
        }
        field(5; Rate; Decimal)
        {
            Caption = 'Rate';
        }
        field(6; Amount; Decimal)
        {
            Caption = 'Amount';
        }
        field(7; "Reduces Tax"; Boolean)
        {
            Caption = 'Reduces Tax';
        }
        field(8; Tax; Boolean)
        {
            Caption = 'Tax';
        }
        field(14; "Account No"; Code[50])
        {

            TableRelation = "G/L Account"."No.";
        }
    }
    keys
    {
        key(PK; "Request No.", "Employee No", "PD Transaction Code", "Transaction Code")
        {
            Clustered = true;
        }
    }
}
