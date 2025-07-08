table 52203776 "Allowance Tax Set Up"
{
     DrillDownPageID = "Allowance Tax Set Up";
    LookupPageID = "Allowance Tax Set Up";
    Caption = 'Allowance Deduction Set Up';
    fields
    {
        field(1; "Tax Code"; Code[20])
        {
            Caption ='Deduction Code';
        }
        field(2; "Tax Percentage"; Decimal)
        {
            Caption = 'Deduction Percentage';
        }
        field(3; "Tax Account"; Code[30])
        {

            TableRelation = "G/L Account"."No.";
            Caption = 'Deduction Account';
        }
        field(4; "AHL Expense Account"; Code[20])
        {

            TableRelation = "G/L Account"."No.";
        }
        field(5; "AHL Liability"; Code[20])
        {

            TableRelation = "G/L Account"."No.";

        }
        field(6; "Calculation Method"; Option)
        {
            OptionMembers = "Flat Amount",Percentage,"Bracket Table";
        }
        field(7; "Bracket Table"; Code[10])
        {
            TableRelation = "Bracket Table"."Table Code";
        }
        field(8; Tax; Boolean)
        {
            trigger OnValidate()
            begin
                if "Reduces Tax" then begin
                    "Tax" := false;
                end;
                if "Tax" then begin
                    "Reduces Tax" := false;
                end;
            end;
        }
        field(9; "Reduces Tax"; Boolean)
        {
            trigger OnValidate()
            begin
                if "Reduces Tax" then begin
                    "Tax" := false;
                end;
                if "Tax" then begin
                    "Reduces Tax" := false;
                end;
            end;
        }
        field(10;Description; Text[100])
        {
            Caption = 'Description';
        }

    }

    keys
    {
        key(Key1; "Tax Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

