page 52203679 "Leave Calendar Card"
{
    InsertAllowed = true;
    ModifyAllowed = true;
    PageType = Document;
    PromotedActionCategories = 'New,Process,Reports,Functions,,Accrual Periods';
    SourceTable = "Leave Calendar";
    ApplicationArea = all;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Calendar Code"; Rec."Calendar Code")
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                }
                field("Current Leave Calendar"; Rec."Current Leave Calendar")
                {
                    ApplicationArea = All;
                }
                field("Date Created"; Rec."Date Created")
                {
                    ApplicationArea = All;
                }
                field("Last Modified By"; Rec."Last Modified By")
                {
                    ApplicationArea = All;
                }
                field("Date Modified"; Rec."Date Modified")
                {
                    ApplicationArea = All;
                }
            }
            part(Control12; "HR Non Working Days & Dates")
            {
                Applicationarea = all;
            }
            part(Control10; "HR Leave Calendar Lines")
            {
                ApplicationArea = all;
                SubPageLink = Code = FIELD("Calendar Code");
            }
            part(Control14; "Accrual Periods")
            {
                ApplicationArea = all;
                Editable = true;
                SubPageLink = "Calender Code" = FIELD("Calendar Code");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Create Accrual Periods")
            {
                Caption = 'Create Accrual Periods';
                Image = CalculateCalendar;
                Promoted = true;
                PromotedCategory = Category6;
                ApplicationArea = Basic;

                trigger OnAction()
                var
                    Text8000: Text;
                    TEXT0025: Label 'Saturday';
                    TEXT0026: Label 'Sunday';
                begin
                    Rec.TestField("Calendar Code");
                    Rec.TestField("Start Date");

                    Evaluate(DateFormulaVariable, '<1M>');
                    //CreateAccrualCalender.IanCreateCalender(Rec."Calendar Code", CalcDate('CM', Rec."Start Date"), DateFormulaVariable, 11);
                    CreateAccrualCalender.CreateAccrualCalender(Rec."Calendar Code", Rec."Start Date",Rec."End Date", DateFormulaVariable, 11);
                end;
            }
            action("Assign Entitlement")
            {
                Caption = 'Assign Entitlement';
                Image = Add;
                Promoted = true;
                PromotedCategory = Category6;
                ApplicationArea = Basic;

                trigger OnAction()
                var
                    CloseLeavePeriod: Codeunit "Close Leave Period";
                begin
                    Rec.TestField("Calendar Code");
                    Rec.TestField("Start Date");
                    CloseLeavePeriod.AssignPeriodEntitlement(Rec);
                end;

            }
        }
    }

    var
        Day: Date;
        Date: Record Date;
        HRCalendarList: Record "Leave Calendar";
        CreateAccrualCalender: Codeunit "Create Accrual Calender";
        DateFormulaVariable: DateFormula;

    local procedure fn_DetermineNonWorking(currDate: Date) isNonWorking: Boolean
    var
        HRNonWorkingDays: Record "Non Working Days & Dates";
    begin
        /*
        isNonWorking:=FALSE;
        HRCalendarList.Reason:='';
        
        HRNonWorkingDays.Reset();
        IF HRNonWorkingDays.GET(currDate) THEN
        BEGIN
            isNonWorking:=TRUE;
            HRCalendarList.Reason:=HRNonWorkingDays.Reason;
        END;
        */

    end;
}

