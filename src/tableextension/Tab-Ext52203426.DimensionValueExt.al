tableextension 52203426 "Dimension Value Ext" extends "Dimension Value"
{
    fields
    {
        field(70000; "Max No. of Employees"; Integer)
        {

        }
        field(70001; "Minimum No. of Employees"; Integer)
        {

        }
        field(70002; "Dimension 1 Link Code"; Code[50])
        {

            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(70003; "Dimension 2 Link Code"; Code[50])
        {

            TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(70004; "Dimension 3 Link Code"; Code[50])
        {

            //TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(70005; "Dimension 4 Link Code"; Code[50])
        {

            //TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(4));
        }
        field(70006; Establishment; Integer)
        {

        }
        field(70007; "Headed By"; Code[20])
        {
            TableRelation = Employee."No." WHERE("Employee Status" = const(Active));
            trigger OnValidate()
            var
                Emp: Record Employee;
                OrganisationMgmt: Codeunit "Organisation Management";
            begin
                if Emp.Get("Headed By") then begin
                    "Headed By Name" := Emp.FullName();
                end else begin
                    "Headed By Name" := '';
                end;
                if Rec."Headed By" <> '' then
                    if Rec."Headed By" <> xRec."Headed By" then begin
                        OrganisationMgmt.ChangeManagers(Rec."Dimension Code", Rec.Code, xRec."Headed By", Rec."Headed By");
                    end;
            end;
        }
        field(70008; "Appraisal Calendar"; Code[40])
        {
            TableRelation = "Appraisal Calender"."Calendar Code";
            FieldClass = FlowFilter;
        }
        field(70009; "Headed By Name"; Text[150])
        {
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Full Name" where("No." = field("Headed By")));
        }

        modify(Blocked)
        {
            Caption = 'Deactivated';
            ToolTip = 'Indicates whether the dimension value is deactivated.';
        }

    }
    keys
    {
        key(Key10; "Dimension 1 Link Code")
        {

        }

    }

    Procedure NoofStaff(DimensionCode: Code[20]; DimensionValue: Code[20]): Integer
    var
        DimensionValues: Record "Dimension Value";
        Emp: Record Employee;
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        GeneralLedgerSetup.Get();
        Emp.Reset();
        if GeneralLedgerSetup."Shortcut Dimension 1 Code" = DimensionCode then
            Emp.SetRange("Global Dimension 1 Code", DimensionValue)
        else if GeneralLedgerSetup."Shortcut Dimension 2 Code" = DimensionCode then
            Emp.SetRange("Global Dimension 2 Code", DimensionValue)
        else if GeneralLedgerSetup."Shortcut Dimension 3 Code" = DimensionCode then
            Emp.SetRange("Global Dimension 3 Code", DimensionValue)
        else if GeneralLedgerSetup."Shortcut Dimension 4 Code" = DimensionCode then
            Emp.SetRange("Global Dimension 4 Code", DimensionValue);
        if Emp.FindSet() then begin
            Exit(Emp.Count());
        end;
        exit(0);
    end;
}