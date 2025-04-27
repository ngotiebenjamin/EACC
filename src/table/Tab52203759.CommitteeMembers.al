table 52203759 "Committee Members"
{
    Caption = 'Committee Members';
    LookupPageId = "Committee Members";
    DrillDownPageId = "Committee Members";
    
    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(2; "Member No."; Code[20])
        {
            Caption = 'Member No.';
            TableRelation = Employee."No." where(Status=const(Active));
            trigger OnValidate()
            var
            Emp: Record Employee;
            begin
           if Emp.Get("Member No.") then begin
            "Member Name" := Emp.FullName();
            Designation := Emp."Job Description";
            end;
            end;
        }
        field(3; "Member Name"; Text[100])
        {
            Caption = 'Member Name';
        }
        field(4; Designation; Text[100])
        {
            Caption = 'Designation';
        }
        field(5; Role;Enum "Committee Role")
        {
            Caption = 'Role';
        }
          field(6; "No. of Members"; Integer)
        {
            Caption = 'No. of Members';
            fieldclass = FlowField;
            CalcFormula = Count("Committee Members" where ("Document No." = field("Document No.")));
        }
        
    }
    keys
    {
        key(PK; "Document No.","Member No.")
        {
            Clustered = true;
        }
    }
}
