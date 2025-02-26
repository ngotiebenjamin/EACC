tableextension 52203426 "Dimension Value Ext" extends "Dimension Value"
{
    fields
    {
        // modify(Name)
        // {
        //     Width = 250;
        // }
        // modify("Dimension Code")
        // {
        //     Width = 50;
        // }
        // modify(Code)
        // {
        //     Width = 50;
        // }
        field(70000; "Max No. of Employees"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(70001; "Minimum No. of Employees"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(70002; "Dimension 1 Link Code"; Code[50])
        {
            DataClassification = CustomerContent;
            //TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(1));
        }
        field(70003; "Dimension 2 Link Code"; Code[50])
        {
            DataClassification = CustomerContent;
            //TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(2));
        }
        field(70004; "Dimension 3 Link Code"; Code[50])
        {
            DataClassification = CustomerContent;
            //TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(3));
        }
        field(70005; "Dimension 4 Link Code"; Code[50])
        {
            DataClassification = CustomerContent;
            //TableRelation = "Dimension Value".Code WHERE("Global Dimension No." = CONST(4));
        }
    }
}