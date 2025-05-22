page 52203976 Channels
{
    ApplicationArea = All;
    Caption = 'Channels';
    PageType = List;
    SourceTable = Channel;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Channel; Rec.Channel)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Channel field.', Comment = '%';
                }
            }
        }
    }
}
