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
        field(70007;"Headed By"; Code[20])
        {
            TableRelation = Employee."No." WHERE("Employee Status" = const(Active));
        }
        field(70008;"Appraisal Calendar"; Code[40])
        {
            TableRelation = "Appraisal Calender"."Calendar Code";
            FieldClass = FlowFilter;
        }
        // field(70007; "No. of Employees"; Integer)
        // {
        //     FieldClass = FlowField;
        //     // CalcFormula = Count(Employee where())
        // }
        modify(Blocked)
        {
            Caption = 'Deactivated';
            ToolTip = 'Indicates whether the dimension value is deactivated.';
        }
       
    }
    keys
    {
        key(Key10;"Dimension 1 Link Code")
        {

        }
        
    }
}