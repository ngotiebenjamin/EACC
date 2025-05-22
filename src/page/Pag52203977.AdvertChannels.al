page 52203977 "Advert Channels"
{
    ApplicationArea = All;
    Caption = 'Advert Channels';
    PageType = ListPart;
    SourceTable = "Advert Channels";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Advert No."; Rec."Advert No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Advert No. field.', Comment = '%';
                }
                field(Channel; Rec.Channel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Channel field.', Comment = '%';
                }
              
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Amount field.', Comment = '%';
                }
            }
            field("Total Cost";Rec."Total Cost")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Total Cost field.', Comment = '%';
                }
        }
    }
}
