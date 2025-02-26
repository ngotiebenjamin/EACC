page 52203875 "Training Applications PA"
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
    SourceTableView = WHERE(Status = CONST("Pending Approval"));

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
                field(Period; Rec.Period)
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
                field("Approval Entries"; Rec."Approval Entries")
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

