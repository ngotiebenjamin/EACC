page 52203918 "Overtime Details"
{
    ApplicationArea = All;
    Caption = 'Overtime Details';
    PageType = List;
    SourceTable = "Overtime Lines";
    Editable = false;
    RefreshOnActivate = true;
    
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec.EmployeeName())
                {
                    Applicationarea = all;
                }
                field(Date; Rec.Date)
                {
                    Applicationarea = all;
                }
                field("Start Time"; Rec."Start Time")
                {
                    Applicationarea = all;
                }
                field("End Time"; Rec."End Time")
                {
                    Applicationarea = all;
                }
                field("Hours Worked"; Rec."Hours Worked")
                {
                    Applicationarea = all;
                }
                field("Work Done"; Rec."Work Done")
                {
                    Applicationarea = all;
                }
                field("Application No"; Rec."Application No")
                {
                    Applicationarea = all;
                }
                field("Line No"; Rec."Line No")
                {
                    Applicationarea = all;
                }
                
            }
        }
    }
}
