page 52203582 "Grievance Witnesses"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Grievance Witnesses";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Grievance No"; Rec."Grievance No")
                {
                    Visible = false;
                }
                field("Line No"; Rec."Line No")
                {
                    Visible = false;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}

