page 52204003 "Dimensions Ext"
{
    ApplicationArea = All;
    Caption = 'Dimensions';
    PageType = List;
    SourceTable = Dimension;
    CardPageId = "Dimension Card";
    SourceTableView = where(Blocked = const(false));
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                 field("Code"; Rec.Code)
                {
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies the code for the dimension.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies the name of the dimension code.';
                }
                field("Code Caption"; Rec."Code Caption")
                {
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies the caption of the dimension code. This is displayed as the name of dimension code fields.';
                }
                field("Filter Caption"; Rec."Filter Caption")
                {
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies the caption of the dimension code when used as a filter. This is displayed as the name of dimension filter fields.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies a description of the dimension code.';
                }
                field(Blocked; Rec.Blocked)
                {
                    ApplicationArea = Dimensions;
                    ToolTip = 'Specifies that the related record is blocked from being posted in transactions, for example a customer that is declared insolvent or an item that is placed in quarantine.';
                }
            }
        }
    }
}
