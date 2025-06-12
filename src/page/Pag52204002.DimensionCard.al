page 52204002 "Dimension Card"
{
    ApplicationArea = All;
    Caption = 'Dimension Card';
    PageType = Card;
    SourceTable = Dimension;
    
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                ShowCaption =false;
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
            part(DimensionValues;"Dimension Values C")
            {
                ApplicationArea = Dimensions;
                Caption = 'Dimension Values';
                SubPageLink = "Dimension Code" = field(Code);
                UpdatePropagation =Both;
            }
        }
    }
}
