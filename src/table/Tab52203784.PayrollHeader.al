table 52203784 "Payroll Header"
{
    Caption = 'Payroll Header';
    DataPerCompany = false;
    
    fields
    {
        field(1; PYEAR; Integer)
        {
            Caption = 'PYEAR';
        }
        field(2; PMONTH; Integer)
        {
            Caption = 'PMONTH';
        }
        field(3; HDATE; Date)
        {
            Caption = 'HDATE';
        }
        field(4; " DESCRIPTION"; Text[150])
        {
            Caption = ' DESCRIPTION';
        }
        field(5; HTYPE; Integer)
        {
            Caption = 'HTYPE';
        }
        field(6; IDENTIFIER; Code[50])
        {
            Caption = 'IDENTIFIER';
        }
    }
    keys
    {
        key(PK; IDENTIFIER)
        {
            Clustered = true;
        }
    }
}
