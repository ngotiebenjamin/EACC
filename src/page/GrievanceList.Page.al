page 52203581 "Grievance List"
{
    CardPageID = "Grievance Card";
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = Grievances;
    SourceTableView = WHERE(Status = FILTER(New | "Awaiting Consent"));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(No; rec.No)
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
            }
        }
    }

    actions
    {
    }
}

