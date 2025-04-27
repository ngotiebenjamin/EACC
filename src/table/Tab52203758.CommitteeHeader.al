table 52203758 "Committee Header"
{
    Caption = 'Committee Header';
    LookupPageId = Committees;
    DrillDownPageId = Committees;
    
    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
        }
        field(2; "Reference No."; Code[50])
        {
            Caption = 'Reference No.';
        }
        field(3; Name; Text[200])
        {
            Caption = 'Name';
        }
        field(4; "Approval Status"; Enum "App Status")
        {
            Caption = 'Approval Status';
        }
        field(5; "No. of Members"; Integer)
        {
            Caption = 'No. of Members';
            fieldclass = FlowField;
            CalcFormula = Count("Committee Members" where ("Document No." = field("No.")));
        }
        field(6; "Standing Committee"; Boolean)
        {
            Caption = 'Standing Committee';
        }
       field(7; Role; Text[200])
       {
       
       }
    }
    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
    fieldgroups{
        fieldgroup(Brick;"No.", "Reference No.", Name, "Approval Status", "No. of Members", "Standing Committee")
        {
        }
        fieldgroup(DropDown;"No.", "Reference No.", Name, "Approval Status", "No. of Members", "Standing Committee")
        {
        }
    }
    trigger OnInsert()
    var
    HRSetup: Record "Human Resources Setup";
     NoSeries: Codeunit "No. Series";
    begin
       if "No." = '' then begin
         HRSetup.Get();
            "No." := NoSeries.GetNextNo(HRSetup."Committee Nos");
        end;
    end;

}
