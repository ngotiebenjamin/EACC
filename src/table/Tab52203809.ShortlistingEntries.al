table 52203809 "Shortlisting Entries"
{
    Caption = 'Shortlisting Entries';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Shortlist No."; Code[20])
        {
            Caption = 'Shortlist No.';
        }
        field(2; "Stage Code"; Code[30])
        {
            Caption = 'Stage Code';
        }
        field(3; "Application No."; Code[20])
        {
            Caption = 'Application No.';
        }
        field(4;"Shortlisting Status"; Enum "Shortlisting Status")
        {
            Caption = 'Shortlisting Status';
        }
        field(5;"Shortlisting Entries";Integer)
        {

        }
        field(6;"Non-Shortlist Entries";Integer)
        {
            Caption = 'Non-Shortlist Entries';
        }
        
    }
    keys
    {
        key(PK; "Shortlist No.","Stage Code","Application No.")
        {
            Clustered = true;
        }
    }
}
