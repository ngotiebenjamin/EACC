table 52203778 "Allowance Matrix"
{
    Caption = 'Allowance Matrix';
    DataClassification = ToBeClassified;
    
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
        }
        field(5; Rate; Decimal)
        {
            Caption = 'Rate';
        }
        field(6; Amount; Decimal)
        {
            Caption = 'Amount';
        }
    }
    keys
    {
        key(PK; "Request No.","Employee No","PD Transaction Code","Transaction Code")
        {
            Clustered = true;
        }
    }
}
