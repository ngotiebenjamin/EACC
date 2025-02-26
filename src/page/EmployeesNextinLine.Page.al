page 52203559 "Employees Next in Line"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Next Employees in Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Job Code"; Rec."Job Code")
                {
                    Applicationarea = all;
                }
                field("Job Title"; Rec."Job Title")
                {
                    Applicationarea = all;
                }
                field("Has Qualifications"; Rec."Has Qualifications")
                {
                    Applicationarea = all;
                }
                field("Service Period Attained"; Rec."Service Period Attained")
                {
                    Applicationarea = all;
                }
                field("Perfomance Rating Attained"; Rec."Perfomance Rating Attained")
                {
                    Applicationarea = all;
                }
                field("Has Running Disciplinary"; Rec."Has Running Disciplinary")
                {
                    Applicationarea = all;
                }
                field("Raised Resignation"; Rec."Raised Resignation")
                {
                    Applicationarea = all;
                }
                field("Has Grade"; Rec."Has Grade")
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

