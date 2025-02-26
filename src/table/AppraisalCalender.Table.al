table 52203430 "Appraisal Calender"
{

    fields
    {
        field(1; "Calendar Code"; Code[40])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Calendar Description"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Calendar Type"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Predifined,Custom';
            OptionMembers = " ",Predifined,Custom;
        }
        field(4; "Appraisal Period"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Monthly,Quarterly,Yearly';
            OptionMembers = " ",Monthly,Quarterly,Yearly;

            trigger OnValidate()
            begin
                if not ("Appraisal Period" in ["Appraisal Period"::" "]) then begin
                    TestField("Period Start Date");
                    TestField("Period End Date");
                end;

                // IF xRec."Appraisal Period"<>Rec."Appraisal Period" THEN
                //  IF IanFindAppraisalCalenderLines("Calendar Code") THEN
                //    IanDeleteAppraisalCalenderLines("Calendar Code");
                //
                // IF "Appraisal Period" IN ["Appraisal Period"::Monthly] THEN
                //  EVALUATE("Period Length",'1M');
                // IF "Appraisal Period" IN ["Appraisal Period"::Quarterly] THEN
                //  EVALUATE("Period Length",'3M');
                // IF "Appraisal Period" IN ["Appraisal Period"::Yearly] THEN
                //  EVALUATE("Period Length",'1Y');
                //
                // IF NOT ("Appraisal Period" IN ["Appraisal Period"::" "]) THEN
                //  VALIDATE("Period Length");
            end;
        }
        field(5; "Period Start Date"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin

                // IF "Period Start Date"=0D THEN
                //  BEGIN
                //    IF IanFindAppraisalCalenderLines(Rec."Calendar Code") THEN
                //      IanDeleteAppraisalCalenderLines(Rec."Calendar Code");
                //  END;

                if "Period Start Date" <> 0D then begin
                    "Period End Date" := CalcDate('1Y', "Period Start Date");
                end;
            end;
        }
        field(6; "Period End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Period Length"; DateFormula)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                // IF FORMAT("Period Length")<>'' THEN
                //  BEGIN
                //    TESTFIELD("Period Start Date");
                //    TESTFIELD("Period End Date");
                //    IanDeleteAppraisalCalenderLines("Calendar Code");
                //    IanGenerateAppraisalCalenderLines("Calendar Code","Period End Date","Period Length","Period Start Date");
                //  END;
            end;
        }
        field(8; "Current Calender"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(9; Closed; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(10; "Closed By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(11; "Closed On"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(12; "Opened On"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(13; "Opened By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(14; "Mid Year Appraisal Start Date"; Date)
        {
        }
        field(15; "Mid Year Appraisal End Date"; Date)
        {
        }
        field(16; "Goal Setting Start Date"; Date)
        {
        }
        field(17; "Goal Setting End Date"; Date)
        {
        }
        field(18; "EY Appraisal Start Date"; Date)
        {
        }
        field(19; "EY Appraisal End Date"; Date)
        {
        }
        field(20; "Long Term Objective End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(21; "Previous Calender"; Code[70])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Calendar Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        ApplCldrlines: Record "Appraisal Calender Lines";

    local procedure IanDeleteAppraisalCalenderLines(CalendarCode: Code[40])
    var
        AppraisalCalendarLines: Record "Appraisal Calender Lines";
    begin
        AppraisalCalendarLines.Reset();
        AppraisalCalendarLines.SetRange("Calender Code", CalendarCode);
        if AppraisalCalendarLines.FindSet then
            AppraisalCalendarLines.DeleteAll;
    end;

    local procedure IanFindAppraisalCalenderLines(CalendarCode: Code[40]): Boolean
    var
        AppraisalCalendarLines: Record "Appraisal Calender Lines";
    begin
        AppraisalCalendarLines.Reset();
        AppraisalCalendarLines.SetRange("Calender Code", CalendarCode);
        if AppraisalCalendarLines.FindSet then
            exit(AppraisalCalendarLines.FindFirst);
    end;

    local procedure IanGenerateAppraisalCalenderLines(CalendarCode: Code[40]; PeriodEndDate: Date; PeriodLength: DateFormula; PeriodStartDate: Date)
    var
        AppraisalCalendarLines: Record "Appraisal Calender Lines";
        CurrentLineEndDate: Date;
        CurrentLineStartDate: Date;
    begin
        CurrentLineStartDate := PeriodStartDate;
        CurrentLineEndDate := CalcDate(PeriodLength, CurrentLineStartDate);
        //ERROR('CurrentLineStartDate %1, CurrentLineEndDate %2',CALCDATE('-1D',CurrentLineEndDate),CurrentLineEndDate);
        while CurrentLineEndDate <= CalcDate('-1D', PeriodEndDate) do begin
            AppraisalCalendarLines.Init;
            AppraisalCalendarLines."Calender Code" := "Calendar Code";
            AppraisalCalendarLines."Start Date" := CurrentLineStartDate;
            AppraisalCalendarLines."End Date" := CalcDate('-1D', CurrentLineEndDate);
            AppraisalCalendarLines.Validate("End Date");
            if AppraisalCalendarLines.Insert then begin
                CurrentLineEndDate := CalcDate(PeriodLength, CurrentLineEndDate);
                CurrentLineStartDate := CalcDate(PeriodLength, CurrentLineStartDate);
            end;
        end;
    end;
}

