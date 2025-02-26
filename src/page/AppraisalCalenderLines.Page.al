page 52203438 "Appraisal Calender Lines"
{
    PageType = listPart;
    Applicationarea = all;
    SourceTable = "Appraisal Calender Lines";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Start Date"; Rec."Start Date")
                {
                    Applicationarea = all;
                    ToolTip = 'Start Date';

                }
                field("End Date"; Rec."End Date")
                {
                    Applicationarea = all;
                    ToolTip = 'End Date';
                }
                field("Period Name"; Rec."Period Name")
                {
                    ToolTip = 'Period Name';
                    Applicationarea = all;
                }
                field(Closed; Rec.Closed)
                {
                    Applicationarea = all;
                    ToolTip = 'Closed';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Functions)
            {
                action("Close Period")
                {
                    ApplicationArea = all;
                    Caption = 'Close Period & Open New';
                    ToolTip = 'Close Period & Open New';
                    Image = ClosePeriod;

                    trigger OnAction()
                    var
                        AppraisalCalendarLines: Record "Appraisal Calender Lines";
                    begin

                        if not Confirm('Are you sure you want to close appraisal period?') then
                            exit;

                        AppraisalCalendarLines.Reset();
                        AppraisalCalendarLines.SetCurrentKey("Start Date");
                        AppraisalCalendarLines.SetRange("Calender Code", Rec."Calender Code");
                        AppraisalCalendarLines.SetRange(Closed, false);
                        if AppraisalCalendarLines.FindFirst() then
                            HrAppraisalManagement.IanOnCloseAppraisalCalenderPeriod(AppraisalCalendarLines)
                        else
                            Message('No Open Period was found');
                    end;
                }
            }
        }
    }

    var
        HrAppraisalManagement: Codeunit "Hr Appraisal Management";
}

