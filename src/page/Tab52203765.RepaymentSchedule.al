table 52203765 "Repayment Schedule"
{
    Caption = 'Repayment Schedule';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Request No."; Code[20])
        {
            Caption = 'Request No.';
        }
        field(2; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(3; "Installment No."; Code[50])
        {
            Caption = 'Installment No.';
        }
        
        field(4; Month; Text[30])
        {
            Caption = 'Month';
        }
        field(5; "Expected Date"; Date)
        {
            Caption = 'Expected Date';
        }
        field(6; "Principal Amount"; Decimal)
        {
            Caption = 'Principal Amount';
        }
        field(7; "Interest Amount"; Decimal)
        {
            Caption = 'Interest Amount';
        }
        field(8; "Installment Amount"; Decimal)
        {
            Caption = 'Installment Amount';
        }
        field(9; "Running Balance"; Decimal)
        {
            Caption = 'Running Balance';
        }
    }
    keys
    {
        key(PK; "Request No.","Entry No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    begin
        Rec."Entry No." := GetLastEntryNo()+1;
    end;
     procedure GetLastEntryNo(): Integer;
    var
        FindRecordManagement: Codeunit "Find Record Management";
    begin
        exit(FindRecordManagement.GetLastEntryIntFieldValue(Rec, FieldNo("Entry No.")))
    end;
}
