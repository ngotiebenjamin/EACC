page 52203610 "HR Medical Calendar List"
{
    //CardPageID = medical cal;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Medical Calendar";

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
                field(Description; Rec.Description)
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
                field("Current Leave Calendar"; Rec."Current Leave Calendar")
                {
                    Applicationarea = all;
                }
                field(Closed; Rec.Closed)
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
                    if not Confirm('Are you sure you want to close medical Period ' + Format(Rec."Calendar Code") + ' And Open ' +
                                    Format(Date2DMY(CalcDate('+1D', Rec."End Date"), 3))) then
                        exit;

                    CloseMedicalPeriod.IanOnCloseMedicalYear(Rec);
                end;
            }
        }
    }

    var
        CloseMedicalPeriod: Codeunit "Close Medical Calender";
}

