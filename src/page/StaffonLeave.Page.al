page 52203851 "Staff on Leave"
{
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Staff on Leave";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field("Leave Type"; Rec."Leave Type")
                {
                    Applicationarea = all;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Applicationarea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    Applicationarea = all;
                }
                field(Reliever; Rec.Reliever)
                {
                    Applicationarea = all;
                }
                field(Department; Rec.Department)
                {
                    Applicationarea = all;
                }
                field("Supervisor No"; Rec."Supervisor No")
                {
                    Applicationarea = all;
                }
                field("Division"; Rec.Division)
                {
                    Applicationarea = all;
                }
                field("Is HOD"; Rec."Is HOD")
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

