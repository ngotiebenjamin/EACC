table 52203757 "Leave Handover Notes"
{
    Caption = 'Leave Handover Notes';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Leave Application No."; Code[20])
        {
            Caption = 'Leave Application No.';
        }
        field(2; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(4; Note; Text[200])
        {
            Caption = 'Note';
        }
    }
    keys
    {
        key(PK; "Leave Application No.","Line No.")
        {
            Clustered = true;
        }
    }
}
