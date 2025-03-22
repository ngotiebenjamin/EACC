page 52203766 "Training Plan"
{
    ApplicationArea = All;
    Caption = 'Training Plan';
    PageType = Card;
    SourceTable = "Training plan";
    
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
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
            part("Training Plan Lines";"Training Plan Lines")
            {
                Caption = 'Training Plan Lines';
                SubPageLink = "Training Calender" = field("Calender Code");
                UpdatePropagation = Both;

            }
        }
    }
}
