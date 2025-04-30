table 52203780 "Gratuity Payments"
{
    Caption = 'Gratuity Payments';

    
    fields
    {
        field(1; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
        }
        field(2; "Contract No."; Code[20])
        {
            Caption = 'Contract';
        }
        field(3; "Contract Line No."; Integer)
        {
            Caption = 'Contract Line No.';
        }
        field(4; "Contract Start Date"; Date)
        {
            Caption = 'Contract Start Date';
        }
        field(5; "Contract End Date"; Date)
        {
            Caption = 'Contract End Date';
        }
        field(6; "Gratuity Amount"; Decimal)
        {
            Caption = 'Gratuity Amount';
        }
        field(7;Paid; Boolean)
        {
            Caption = 'Paid';
        }
        field(8;"Payroll Period"; Date)
        {
            Caption = 'Payroll Period';
        }
        field(9;"Transaction Code";Code[20])
        {
            Caption = 'Transaction Code';
        }
        field(10;"Basic Pay";Decimal)
        {
            Caption = 'Basic Pay';
        }
        field(11;"Attachment Basic Pay";Decimal)
        {
            Caption = 'Attachment Basic Pay';
        }
        field(12;"Attachment Gratuity Amount";Decimal)
        {
            Caption = 'Attachment Gratuity';
        }
    }
    keys
    {
        key(PK; "Employee No.","Contract No.","Contract Line No.","Payroll Period")
        {
            Clustered = true;
        }
    }
}
