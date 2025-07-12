table 52203644 "Appraisal Comment"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
      
            
        }
        field(2; "Employee No"; Code[20])
        {
            TableRelation = Employee;
            trigger OnValidate()
            var
            Emp: Record Employee;
            begin
                if Emp.Get(Rec."Employee No") then begin
                    Rec."Employee Name" := Emp.FullName();
                end else begin
                    Rec."Employee Name" := '';
                end;
            end;
        }
        field(3; "Appraisal No"; Code[20])
        {
            trigger OnValidate()
            var
                AppraisalHeader: Record "Appraisal Header";
            begin
            end;
        }
        field(4; Comments; Text[250])
        {
            
        }
        field(5;"Appraisal Status"; Text[50])
        {
            Caption = 'Appraisal Status';
            
        }
        field(6;"Employee Name"; Text[100])
        {
            Caption = 'Employee Name';
            Editable = false;
        }

    }

    keys
    {
        key(Key1;  "Appraisal No", "Employee No","Line No")
        {
        }
    }

    fieldgroups
    {
    }
    trigger OnInsert()
    var
    AppraisalComment: Record "Appraisal Comment";
    begin
        AppraisalComment.Reset();
        AppraisalComment.SetCurrentKey("Line No");
        
        AppraisalComment.SetRange("Appraisal No", Rec."Appraisal No");
        if AppraisalComment.FindLast() then
            Rec."Line No" := AppraisalComment."Line No" + 1
        else
            Rec."Line No" := 1;
    end;
}

