page 52203967 "Academic Grades"
{
    ApplicationArea = All;
    Caption = 'Academic Grades';
    PageType = List;
    SourceTable = "Academic Grade";
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Level;Rec.Level)
                {
                    ApplicationArea = All;
                }
                field(Grade;Rec.Grade)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
