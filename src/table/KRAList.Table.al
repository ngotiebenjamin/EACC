table 52203595 "KRA List"
{

    fields
    {
        field(1; Department; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2),"Dimension 1 Link Code" = field("Global Dimension 1 Code"));
            
        }
        field(2; "KRA Description"; Text[200])
        {
            
        }
        field(3; "Entry No"; Integer)
        {
            AutoIncrement = true;
            
        }
        field(4;"Appraisal Calendar"; Code[40])
        {
            TableRelation = "Appraisal Calender"."Calendar Code";
            
        }
        field(5;"Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
            Caption = 'Global Dimension 1 Code';
            CaptionClass = '1,2,1';
        }
    }

    keys
    {
        key(Key1; "Appraisal Calendar","Global Dimension 1 Code","Entry No")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Department, "KRA Description")
        {
        }
    }
    trigger OnInsert()
    var
    KRAs: Record "KRA List";
    begin
        KRAs.Reset();
        KRAs.SetRange("Appraisal Calendar",Rec."Appraisal Calendar");
        if KRAs.FindLast() then
            Rec."Entry No" := KRAs."Entry No" + 1
        else
            Rec."Entry No" := 1;
    end;

    var
        Departments: Record "Training Attended Prev. Year";
}

