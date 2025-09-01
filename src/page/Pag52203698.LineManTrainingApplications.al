page 52203698 "Line Man.Training Applications"
{
    CardPageID = "Training Application Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Training Application";
    SourceTableView = WHERE(Status = FILTER("Supervisor One"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Application No"; Rec."Application No")
                {
                    Applicationarea = all;
                }
                field("Date of Application"; Rec."Date of Application")
                {
                    Applicationarea = all;
                }
                field("Training Calender"; Rec."Training Calender")
                {
                    Applicationarea = all;
                }
                field("Employee No"; Rec."Employee No")
                {
                    Applicationarea = all;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    Applicationarea = all;
                }
                field(Trainer; Rec.Trainer)
                {
                    Applicationarea = all;
                }
                field(Status; Rec.Status)
                {
                    Applicationarea = all;
                }
                field("Supervisor One"; Rec."Supervisor One")
                {
                    Visible = false;
                }
                field("Manager Name"; Rec."Manager Name")
                {
                    Applicationarea = all;
                }
                field(Department; Rec.Department)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
    }
}

