table 52203653 "Payroll Employer Transaction"
{

    fields
    {
        field(1; "Employee Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Transaction Code"; Code[20])
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if PayrollTransactionCode.Get(Rec."Transaction Code") then
                    "Transaction Name" := PayrollTransactionCode."Transaction Name";
            end;
        }
        field(3; "Transaction Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Transaction Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Earning,Deduction';
            OptionMembers = Earning,Deduction;
        }
        field(5; Amount; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(6; Balance; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Payroll Period"; Date)
        {
            DataClassification = CustomerContent;
            TableRelation = "Payroll Periods"."Start Date";
        }
        field(8; "Account To Credit"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(9; "Account To Debit"; Code[20])
        {
            DataClassification = CustomerContent;
        }
         field(10;"Show on Payroll Summary";Boolean)
        {
            
        }
    }

    keys
    {
        key(Key1; "Employee Code", "Transaction Code", "Payroll Period")
        {
        }
    }

    fieldgroups
    {
    }

    var
        PayrollTransactionCode: Record "Payroll Transaction Code";
}

