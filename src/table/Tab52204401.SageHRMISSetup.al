table 52204401 "Sage HRMIS Setup"
{
    
    Caption = 'Sage HRMIS Setup';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            
        }
        field(2; "Database Server"; Text[100])
        {
            Caption = 'Database Server';
            
        }
        field(3; "Database Name"; Text[50])
        {
            Caption = 'Database Name';
            
        }
        field(4; "Database Username"; Text[50])
        {
            Caption = 'Database Username';
            
        }
        field(5; "Database Password"; Text[50])
        {
            Caption = 'Database Password';
            
            ExtendedDatatype = Masked;
        }
        field(6; "Use Windows Authentication"; Boolean)
        {
            Caption = 'Use Windows Authentication';
            
        }
        field(7; "Connection Timeout"; Integer)
        {
            Caption = 'Connection Timeout (seconds)';
            
            InitValue = 30;
        }
        field(8; "Enable Integration"; Boolean)
        {
            Caption = 'Enable Integration';
            
        }
        field(9; "Auto Send Payroll Data"; Boolean)
        {
            Caption = 'Auto Send Payroll Data';
            
        }
        field(10; "Last Connection Test"; DateTime)
        {
            Caption = 'Last Connection Test';
            
            Editable = false;
        }
        field(11; "Connection Status"; Text[250])
        {
            Caption = 'Connection Status';
            
            Editable = false;
        }
        field(12;"Table Name"; Text[100])
        {
            Caption = 'Table Name';
        }
    }

    keys
    {
        key(PK; "Primary Key")
        {
            Clustered = true;
        }
    }
}
