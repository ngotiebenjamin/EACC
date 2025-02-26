page 52203862 "Succession Calender List"
{
    CardPageID = "Succession Calendar Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Succession Calender";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Calender Code"; Rec."Calender Code")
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
                field("Current Period"; Rec."Current Period")
                {
                    Applicationarea = all;
                }
                field(Closed; Rec.Closed)
                {
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("CLose Calender")
            {
                Image = CloseYear;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if not Confirm('Are you sure you want to close the period') then
                        exit;

                    HrTrainingManagement.IanOnCloseSuccessionCalendar(Rec);
                end;
            }
        }
    }

    var
        HrTrainingManagement: Codeunit "Hr Succession Planning";
}

