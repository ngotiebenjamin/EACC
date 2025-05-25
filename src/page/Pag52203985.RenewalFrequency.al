page 52203985 "Renewal Frequency"
{
    ApplicationArea = All;
    Caption = 'Renewal Frequency';
    PageType = List;
    SourceTable = "Renewal Frequency";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Frequency; Rec.Frequency)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Frequency field.', Comment = '%';
                }
            }
        }
    }
}
