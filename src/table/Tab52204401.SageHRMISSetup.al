table 52204401 "Sage HRMIS Setup"
{
    DataClassification = ToBeClassified;
    Caption = 'Sage HRMIS Setup';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            DataClassification = ToBeClassified;
        }
        field(2; "Database Server"; Text[100])
        {
            Caption = 'Database Server';
            DataClassification = ToBeClassified;
        }
        field(3; "Database Name"; Text[50])
        {
            Caption = 'Database Name';
            DataClassification = ToBeClassified;
        }
        field(4; "Database Username"; Text[50])
        {
            Caption = 'Database Username';
            DataClassification = ToBeClassified;
        }
        field(5; "Database Password"; Text[50])
        {
            Caption = 'Database Password';
            DataClassification = ToBeClassified;
            ExtendedDatatype = Masked;
        }
        field(6; "Use Windows Authentication"; Boolean)
        {
            Caption = 'Use Windows Authentication';
            DataClassification = ToBeClassified;
        }
        field(7; "Connection Timeout"; Integer)
        {
            Caption = 'Connection Timeout (seconds)';
            DataClassification = ToBeClassified;
            InitValue = 30;
        }
        field(8; "Enable Integration"; Boolean)
        {
            Caption = 'Enable Integration';
            DataClassification = ToBeClassified;
        }
        field(9; "Auto Send Payroll Data"; Boolean)
        {
            Caption = 'Auto Send Payroll Data';
            DataClassification = ToBeClassified;
        }
        field(10; "Last Connection Test"; DateTime)
        {
            Caption = 'Last Connection Test';
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(11; "Connection Status"; Text[250])
        {
            Caption = 'Connection Status';
            DataClassification = ToBeClassified;
            Editable = false;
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
