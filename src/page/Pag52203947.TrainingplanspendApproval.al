page 52203947 "Training plans pend Approval"
{
    ApplicationArea = All;
    Caption = 'Training plans pending Approval';
    PageType = List;
    SourceTable = "Training plan";
    CardPageId = "Training Plan Pending Approval";
   // SourceTableView = where("Approval Status" = filter(HR|CEO));
    Editable = false;

    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Calender Code"; Rec."Calender Code")
                {
                    ToolTip = 'Specifies the value of the Calender Code field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Calender End Date"; Rec."Calender End Date")
                {
                    ToolTip = 'Specifies the value of the Calender End Date field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Calender Start Date"; Rec."Calender Start Date")
                {
                    ToolTip = 'Specifies the value of the Calender Start Date field.', Comment = '%';
                    ApplicationArea = All;
                }
                field("Total Cost"; Rec."Total Cost")
                {
                    ToolTip = 'Specifies the value of the Total Cost field.', Comment = '%';
                    ApplicationArea = All;
                }
            }
        }
    }
}
