page 52203603 "HR Leave Calendar List"
{
    CardPageID = "Leave Calendar Card";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Leave Calendar";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Calendar Code"; Rec."Calendar Code")
                {
                    ApplicationArea = all;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = all;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = all;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = all;
                }
                field("Current Leave Calendar"; Rec."Current Leave Calendar")
                {
                    ApplicationArea = all;
                }
                field(Closed; Rec.Closed)
                {
                    ApplicationArea = all;
                }
                field("Closed On"; Rec."Closed On")
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Close & Open Period")
            {
                Image = Period;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Rec.TestField(Closed, false);
                    Rec.TestField("Current Leave Calendar", true);
                    if not Confirm('Are you sure you want to close Leave Period ' + Format(Rec."Calendar Code") + ' And Open ' +
                                    Format(Date2DMY(CalcDate('+1D', Rec."End Date"), 3))) then
                        exit;

                    CloseLeavePeriod.IanOnCloseLeavePeriod(Rec);
                end;
            }
        }
    }

    var
        CloseLeavePeriod: Codeunit "Close Leave Period";
}

