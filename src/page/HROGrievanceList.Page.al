page 52203616 "HRO Grievance List"
{
    CardPageID = "Grievance Card";
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = Grievances;
    SourceTableView = WHERE(Status = FILTER(HRO | Accepted));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; Rec.No)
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
                field("Grievance  Against"; Rec."Grievance  Against")
                {
                    Applicationarea = all;
                }
                field(Name; rec.Name)
                {
                    Applicationarea = all;
                }
                field("Grievance Type"; Rec."Grievance Type")
                {
                    Applicationarea = all;
                }
                field(Status; rec.Status)
                {
                    Applicationarea = all;
                }
                field("HRO Emp No"; Rec."HRO Emp No")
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

