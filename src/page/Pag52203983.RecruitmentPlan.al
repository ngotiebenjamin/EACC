page 52203983 "Recruitment Plan"
{
    ApplicationArea = All;
    Caption = 'Recruitment Plan';
    PageType = Card;
    SourceTable = "Recruitment Plan";
    Editable = false;
    
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                
                field("Budget Code"; Rec."Budget Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Budget Code field.', Comment = '%';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Description field.', Comment = '%';
                }
                 field("Total Cost"; Rec."Total Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Total Cost field.', Comment = '%';
                }
            }
            part("HR Requisition Details"; "HR Requisition Details")
            {
                ApplicationArea = All;
                Caption = 'HR Requisition Details';
                SubPageLink = "Budget Code" = field("Budget Code");
            }
        }
    }
}
