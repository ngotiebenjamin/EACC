table 52203430 "Appraisal Calender"
{

    fields
    {
        field(1; "Calendar Code"; Code[40])
        {
            
        }
        field(2; "Calendar Description"; Text[70])
        {
            
        }
        field(3; "Calendar Type"; Option)
        {
            
            OptionCaption = ' ,Predifined,Custom';
            OptionMembers = " ",Predifined,Custom;
        }
        field(4; "Appraisal Frequency"; Option)
        {
            
            OptionCaption = 'Bi-Annually,Annually';
            OptionMembers = "Bi-Annually",Annually;

            trigger OnValidate()
            begin
            //if not ("Appraisal Period" in ["Appraisal Period"::" "]) then begin
                    TestField("Period Start Date");
                    TestField("Period End Date");
              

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
            
        }
        field(7; "Period Length"; DateFormula)
        {
            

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
            
        }
        field(9; Closed; Boolean)
        {
            
        }
        field(10; "Closed By"; Code[70])
        {
            
        }
        field(11; "Closed On"; Date)
        {
            
        }
        field(12; "Opened On"; Date)
        {
            
        }
        field(13; "Opened By"; Code[70])
        {
            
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
            
        }
        field(21; "Previous Calender"; Code[70])
        {
            
        }
        field(22;"Target Setting Guidline"; Blob)
        {
            
        }
        field(23;"Strategic Plan"; Code[50])
        {
            Caption = 'Strategic Plan';
            TableRelation = "Strategic Objective"."Strategic Objective";
        }
        field(24;Initialized; Boolean)
        {
            Caption = 'Initialized';
            Editable = false;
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

     procedure SetTargetSettingGuide(NewTargetSettingGuide: Text)
    var
        OutStream: OutStream;
    begin
        Clear("Target Setting Guidline");
        "Target Setting Guidline".CreateOutStream(OutStream, TEXTENCODING::UTF8);
        OutStream.WriteText(NewTargetSettingGuide);
        Modify();
    end;

    procedure GetTargetSettingGuide(): Text
    var
        TypeHelper: Codeunit "Type Helper";
        InStream: InStream;
    begin
        CalcFields("Target Setting Guidline");
        "Target Setting Guidline".CreateInStream(InStream, TEXTENCODING::UTF8);
        exit(TypeHelper.TryReadAsTextWithSepAndFieldErrMsg(InStream, TypeHelper.LFSeparator(), FieldName("Target Setting Guidline")));
    end;
}

