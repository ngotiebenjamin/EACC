page 52203878 "Training Calender List"
{
    CardPageID = "Training Calendar Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Training Calender";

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
                field("Reopened By"; Rec."Reopened By")
                {
                    Applicationarea = all;
                }
                field("Reopened On"; Rec."Reopened On")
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
                    rec.TestField(Closed, false);
                    if not Confirm('Are you sure you want to close the period') then
                        exit;

                    HrTrainingManagement.IanOnCloseTrainingCalendar(Rec);
                end;
            }
            action("Reopen Calender")
            {
                Image = ReopenPeriod;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TestField(Closed, true);
                    if not Confirm('Are you sure you want to reopen the period') then
                        exit;

                    HrTrainingManagement.IanOnReopenTrainingCalendar(Rec);
                end;
            }
        }
    }

    var
        HrTrainingManagement: Codeunit "Hr Training Management";
}

