page 52203437 "Appraisal Calender"
{
    CardPageID = "Appraisal Calendar Card";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = list;
    UsageCategory = Lists;
    Applicationarea = all;
    SourceTable = "Appraisal Calender";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Calendar Code"; Rec."Calendar Code")
                {
                    Editable = PageFieldEditable;
                    Applicationarea = all;
                }
                field("Calendar Description"; Rec."Calendar Description")
                {
                    Editable = PageFieldEditable;
                    Applicationarea = all;
                }
                field("Appraisal Frequency"; Rec."Appraisal Frequency")
                {
                    Editable = PageFieldEditable;
                    Applicationarea = all;
                }
                field("Period Start Date"; Rec."Period Start Date")
                {
                    Editable = PageFieldEditable;
                    Applicationarea = all;
                }
                field("Period End Date"; Rec."Period End Date")
                {
                    Editable = PageFieldEditable;
                    Applicationarea = all;
                }
                field(Closed; Rec.Closed)
                {
                    Editable = PageFieldEditable;
                    Applicationarea = all;
                }
                field("Current Calender"; Rec."Current Calender")
                {
                    Editable = PageFieldEditable;
                    Applicationarea = all;
                }
                field("Previous Calender"; Rec."Previous Calender") { ApplicationArea = All;}
                field("Strategic Plan";Rec."Strategic Plan")
                {
                    Editable = PageFieldEditable;
                    Applicationarea = all;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(ActionGroup11)
            {
                action("Initialize Appraisal")
                {
                    Image = Start;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Applicationarea = all;
                    trigger OnAction()
                    begin
                        Rec.TestField("Calendar Code");
                        Rec.TestField("Calendar Description");
                        Rec.TestField("Period Start Date");
                        Rec.TestField("Period End Date");
                        Rec.TestField("Goal Setting End Date");
                        Rec.TestField("Goal Setting Start Date");
                        Rec.TestField("EY Appraisal End Date");
                        Rec.TestField("EY Appraisal Start Date");
                        if not Confirm('Are you sure you want to start appraisal for ' + Format(Rec."Calendar Description") + ' ?') then
                            exit;
                        AppraisalReminders.IanOnInitializeAppraisal(Rec);
                    end;
                }
                action("Close Period")
                {
                    Caption = 'Close Period & Open New';
                    Image = ClosePeriod;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Applicationarea = all;
                    trigger OnAction()
                    begin
                        Rec.TestField(Closed, false);

                        if not Confirm('Are you sure you want to close appraisal period?') then
                            exit;

                        AppraisalReminders.IanOnCloseAppraisalCalender(Rec);
                    end;
                }
                action("Initialize Shortterm Appraisal")
                {
                    Image = Start;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Applicationarea = all;
                    trigger OnAction()
                    begin
                        Rec.TestField("Calendar Code");
                        Rec.TestField("Calendar Description");
                        Rec.TestField("Period Start Date");
                        Rec.TestField("Period End Date");
                        Rec.TestField("Goal Setting End Date");
                        Rec.TestField("Goal Setting Start Date");
                        Rec.TestField("EY Appraisal End Date");
                        Rec.TestField("EY Appraisal Start Date");
                        if not Confirm('Are you sure you want to start appraisal for ' + Format(Rec."Calendar Description") + ' ?') then
                            exit;

                        AppraisalReminders.IanOnInitializeAppraisal(Rec);
                    end;
                }
            }
        }
    }

    var
        PageFieldEditable: Boolean;
        AppraisalReminders: Codeunit "Hr Appraisal Management";
        AppraisalHeader: Record "Appraisal Header";

    local procedure IanSetControlAppearance()
    begin
        if Rec.Closed then begin
            PageFieldEditable := false;
        end else
            PageFieldEditable := true;
    end;
}

