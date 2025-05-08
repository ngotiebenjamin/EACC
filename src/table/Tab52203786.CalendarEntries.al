table 52203786 "Calendar Entries"
{
    Caption = 'Calendar Entries';
    
    fields
    {
        field(1; "Emp No."; Code[20])
        {
            Caption = 'Emp No.';
        }
        field(2; "Date"; Date)
        {
            Caption = 'Date';
        }
        field(3; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
    }
    keys
    {
        key(PK; "Emp No.","Date","Entry No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    begin
        "Entry No." := GetLastEntryNo()+1;
    end;
      procedure GetLastEntryNo(): Integer;
    var
        FindRecordManagement: Codeunit "Find Record Management";
    begin
        exit(FindRecordManagement.GetLastEntryIntFieldValue(Rec, FieldNo("Entry No.")))
    end;
}
