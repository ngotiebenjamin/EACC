page 52204002 "Academic Institutions"
{
    ApplicationArea = All;
    Caption = 'Academic Institutions';
    PageType = List;
    SourceTable = "Academic Institution";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Institution; Rec.Institution)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Institution field.', Comment = '%';
                }
            }
        }
    }
}
