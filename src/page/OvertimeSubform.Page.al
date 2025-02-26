page 52203752 "Overtime Subform"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Overtime Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
    }
}

