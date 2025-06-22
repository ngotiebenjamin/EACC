table 52203819 "Payroll Parent Transaction"
{
    Caption = 'Payroll Parent Transaction';
    LookupPageId ="Payroll Parent Transactions";
    DrillDownPageId = "Payroll Parent Transactions";
    fields
    {
        field(1; "Transaction Code"; Code[20])
        {
            Caption = 'Transaction Code';
        }
        field(2; "Transaction Name"; Text[100])
        {
            Caption = 'Transaction Name';
        }
        field(3; "Transaction Type";Enum "Payroll Transaction Type")
        {
            Caption = 'Transaction Type';
        }
        field(4; "G/L Account"; Code[20])
        {
            Caption = 'G/L Account';
            TableRelation = "G/L Account";
            trigger OnValidate()
            var
                GLAccount: Record "G/L Account";
            begin
                if GLAccount.Get("G/L Account") then begin
                    Rec."Account Name" := GLAccount.Name;
                end;
            end;
        }
        field(5; "Account Name"; Text[100])
        {
            Caption = 'Account Name';
        }
    }
    keys
    {
        key(PK; "Transaction Code")
        {
            Clustered = true;
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; "Transaction Code","Transaction Name", "Transaction Type")
        {
            Caption = 'DropDown';
        }
        fieldgroup(Brick; "Transaction Code", "Transaction Name", "Transaction Type", "G/L Account", "Account Name")
        {
            Caption = 'Details';
        }
    }
}
