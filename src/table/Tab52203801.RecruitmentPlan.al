table 52203801 "Recruitment Plan"
{
    Caption = 'Recruitment Plan';
    LookupPageId = "Recruitment Plans";
    DrillDownPageId = "Recruitment Plan";
    
    fields
    {
        field(1; "Budget Code"; Code[10])
        {
            Caption = 'Plan';
        }
        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(3; "Total Cost"; Decimal)
        {
            Caption = 'Total Cost';
            fieldclass = FlowField;
            CalcFormula = Sum("Job Requisition"."Requisition Est. Cost" where("Budget Code" = field("Budget Code")));
        }
        field(4;"Approval Status"; Enum "App Status")
        {
            Caption = 'Approval Status';
           
        }
    }
    keys
    {
        key(PK; "Budget Code")
        {
            Clustered = true;
        }
    }
}
