page 52203475 "Closed Appraisal Calenders"
{
    //CardPageID = "Archived Appraisals Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Appraisal Calender";
    SourceTableView = WHERE(Closed = CONST(true));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Calendar Code"; Rec."Calendar Code")
                {
                    Applicationarea = all;
                }
                field("Calendar Description"; Rec."Calendar Description")
                {
                    Applicationarea = all;
                }
                field("Period Start Date"; Rec."Period Start Date")
                {
                    Applicationarea = all;
                }
                field("Period End Date"; Rec."Period End Date")
                {
                    Applicationarea = all;
                }
                field(Closed; rec.Closed)
                {
                    Applicationarea = all;
                }
                field("Closed By"; Rec."Closed By")
                {
                    Applicationarea = all;
                }
                field("Closed On"; Rec."Closed On")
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

