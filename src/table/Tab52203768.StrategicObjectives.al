table 52203768 "Strategic Objectives"
{
    Caption = 'Strategic Objectives';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Strategic Objective Code"; Code[50])
        {
            Caption = 'Strategic Plan Code';
        }
        field(2; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(3; "Strategic Objective"; Text[300])
        {
            Caption = 'Strategic Objective';
        }
        field(4; "Weight"; Decimal)
        {
            Caption = 'Weight';
            ToolTip = 'Weight of the Strategic Objective';
        }
    }
    keys
    {
        key(PK; "Strategic Objective Code","Entry No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    begin
        Rec."Entry No." := GetLastEntryNo() + 1;
    end;
     procedure GetLastEntryNo(): Integer;
    var
        FindRecordManagement: Codeunit "Find Record Management";
    begin
        exit(FindRecordManagement.GetLastEntryIntFieldValue(Rec, FieldNo("Entry No.")))
    end;
}
