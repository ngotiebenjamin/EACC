table 52203777 "Allowance Deduction Setup"
{
    Caption = 'Allowance Deduction Setup';
    LookupPageId = "Allowance Deduction Setup";
    DrillDownPageId = "Allowance Deduction Setup";

    fields
    {
        field(1; Allowance; Code[20])
        {
            Caption = 'Allowance';
        }
        field(2; "Transaction Code"; Code[20])
        {
            Caption = 'Transaction Code';
            TableRelation = "Allowance Tax Set Up"."Tax Code";
            trigger OnValidate()
            var
                AllowanceTaxSetUp: Record "Allowance Tax Set Up";
            begin
                if AllowanceTaxSetUp.Get("Transaction Code") then begin
                    Rate := AllowanceTaxSetUp."Tax Percentage";
                    "Calculation Method" := AllowanceTaxSetUp."Calculation Method";
                    "Bracket Table" := AllowanceTaxSetUp."Bracket Table";
                    "Reduces Tax" := AllowanceTaxSetUp."Reduces Tax";
                    Tax := AllowanceTaxSetUp.Tax;
                end else begin
                    Rate := 0;
                    "Bracket Table" := '';
                end;
            end;
        }
        field(3; Rate; Decimal)
        {
            Caption = 'Rate';
        }
        field(4; "Calculation Method"; Option)
        {
            OptionMembers = "Flat Amount",Percentage,"Bracket Table";
        }
        field(5; "Bracket Table"; Code[10])
        {
            TableRelation = "Bracket Table"."Table Code";
        }
        field(6; "Reduces Tax"; Boolean)
        {
            Caption = 'Reduces Tax';
        }
        field(7; Tax; Boolean)
        {
            Caption = 'Tax';
        }
        field(8; "Account No."; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account"."No.";
        }
    }
    keys
    {
        key(PK; Allowance, "Transaction Code")
        {
            Clustered = true;
        }
    }
}
