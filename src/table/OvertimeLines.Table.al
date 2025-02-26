table 52203643 "Overtime Lines"
{

    fields
    {
        field(1; "Application No"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Employee No"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(3; Date; Date)
        {
            DataClassification = CustomerContent;
            trigger OnValidate()
            var
                OTLines: Record "Overtime Lines";
            begin
                if Date > Today() then
                    Error('Cannot be future date');
                OTLines.Reset();
                if Rec.Date = 0D then
                    exit;
                // OTLines.SetRange(Date, Rec.Date);
                // OTLines.SetRange("Application No", Rec."Application No");
                // OTLines.SetFilter("Line No", '<>%1', Rec."Line No");
                // if OTLines.FindFirst() then
                //     Error('Duplicate Dates');
            end;
        }
        field(4; "Start Time"; Time)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
            CustomizedCalendarChange: Record "Customized Calendar Change";
            begin
                if "Start Time" = 0T then begin
                    Validate("End Time", 0T);
                    exit;
                end;

                CustomizedCalendarChange.Reset();
                CustomizedCalendarChange.SetRange("Date", Rec.Date);
                if CustomizedCalendarChange.FindFirst() then begin
                    if CustomizedCalendarChange.Nonworking = false then begin
                        HumanResourceSetUp.Get;
                        if ("Start Time" >= HumanResourceSetUp."Work Start Time") and ("Start Time" <= HumanResourceSetUp."Work End Time") then
                        Error('Start time cannot be between %1 and %2 on a working day', HumanResourceSetUp."Work Start Time", HumanResourceSetUp."Work End Time");
                    end;
                end;

                if (xRec."Start Time" <> Rec."Start Time") and (Rec."Start Time" <> 0T) then
                    Validate("End Time");

                DateVar.Reset();
                DateVar.SetRange("Period Start", Rec.Date);
                DateVar.SetRange("Period Type", DateVar."Period Type"::Date);
                if DateVar.FindFirst() then
                    if (DateVar."Period Name" = 'Sunday') or (DateVar."Period Name" = 'Saturday') then
                        exit;

                NonWorkingDaysDates.Reset();
                NonWorkingDaysDates.SetRange(Date, Rec.Date);
                if NonWorkingDaysDates.FindFirst() then
                    if DateVar.Get(DateVar."Period Type"::Date, Rec.Date) then begin
                        if ((not (DateVar."Period Name" = 'Sunday') or (not (DateVar."Period Name" = 'Saturday')))) then
                            exit;
                    end;
                
                HumanResourceSetUp.Get;
                if ("Start Time" > HumanResourceSetUp."Work Start Time") then
                    if ("Start Time" < HumanResourceSetUp."Work End Time") and ("Start Time" > HumanResourceSetUp."Work Start Time") then
                        Error('Start time cannot be between %1 and %2', HumanResourceSetUp."Work Start Time", HumanResourceSetUp."Work End Time");
            end;
        }
        field(5; "End Time"; Time)
        {
            trigger OnValidate()
            var
        Factory: Codeunit IanSoftFactory;
                OTLines: Record "Overtime Lines";
            begin
                if Rec."Start Time" <> 0T then begin
                    OTLines.Reset();
                    OTLines.SetRange(Date, Rec.Date);
                    OTLines.SetRange("Employee No", Rec."Employee No");
                    OTLines.SETFILTER("Line No", '<>%1', Rec."Line No");
                    if OTLines.FindSet() then begin
                        repeat
                            if//((OTLines."Start Time" <= Rec."Start Time") and (OTLines."End Time" >= Rec."End Time")) or
                              ((OTLines."End Time" >= Rec."Start Time") and (OTLines."End Time" <= Rec."End Time")) then
                                Error('%1  is already logged between %2 and %3', OTLines."Line No",
                                        OTLines."Start Time", OTLines."End Time");
                        until OTLines.Next = 0;
                    end;
                end;
                if not Factory.IsNonWorkingDay(Rec.Date,false,false,false) then begin
                        HumanResourceSetUp.Get;
                        if ("End Time" >= HumanResourceSetUp."Work Start Time") and ("End Time" <= HumanResourceSetUp."Work End Time") then
                        Error('Start time cannot be between %1 and %2 on a working day', HumanResourceSetUp."Work Start Time", HumanResourceSetUp."Work End Time");
                    end;
                
                /*
                IF "End Time" = 0T THEN
                    EXIT;


                IF "End Time" <> 0T THEN
                    TESTFIELD("Start Time");

                IF EVALUATE(EndTimeEvaluated, FORMAT("End Time", 0, '<Hours12>:<Minutes,2>:<Seconds,2><Second dec.> <AM/PM>')) THEN
                    "End Time" := EndTimeEvaluated;


                HumanResourceSetUp.GET;
                IF "Start Time" < HumanResourceSetUp."Work Start Time" THEN
                    MorningHours := (HumanResourceSetUp."Work Start Time" - "Start Time") / 60 / 60 / 1000;

                IF ("End Time" > HumanResourceSetUp."Work End Time") AND ("Start Time" < HumanResourceSetUp."Work Start Time") THEN
                    EveningHours := ("End Time" - HumanResourceSetUp."Work End Time") / 60 / 60 / 1000;


                IF (MorningHours > 0) OR (EveningHours > 0) THEN
                    "Hours Worked" := ROUND(MorningHours + EveningHours)
                ELSE
                    "Hours Worked" := ROUND(("End Time" - "Start Time") / 60 / 60 / 1000);



                IsWeekend := FALSE;

                DateVar.Reset();
                DateVar.SETRANGE("Period Start", Rec.Date);
                DateVar.SETRANGE("Period Type", DateVar."Period Type"::Date);
                IF DateVar.FindFirst() then
                    IF (DateVar."Period Name" = 'Sunday') OR (DateVar."Period Name" = 'Saturday') THEN
                        IsWeekend := TRUE;


                NonWorkingDaysDates.Reset();
                NonWorkingDaysDates.SETRANGE(Date, Rec.Date);
                IF NonWorkingDaysDates.FindFirst() then
                    IF DateVar.GET(DateVar."Period Type"::Date, Rec.Date) THEN BEGIN
                        IF ((NOT (DateVar."Period Name" = 'Sunday') OR (NOT (DateVar."Period Name" = 'Saturday')))) THEN
                            IsWeekend := TRUE;
                    END;

                IF IsWeekend THEN
                    "Hours Worked" := ROUND(("End Time" - "Start Time") / 60 / 60 / 1000);

                IF IsWeekend THEN
                    EXIT;

                HumanResourceSetUp.GET;
                IF ("End Time" < HumanResourceSetUp."Work End Time") AND ("End Time" > HumanResourceSetUp."Work Start Time") THEN
                    ERROR('End Time cannot be less than %1', HumanResourceSetUp."Work End Time");

                if "Hours Worked" = 0 then
                    "Hours Worked" := ROUND(("End Time" - "Start Time") / 60 / 60 / 1000);*/
            end;
        }
        field(6; "Hours Worked"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Work Done"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Application No", "Employee No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        HumanResourceSetUp: Record "Human Resources Setup";
        DateVar: Record Date;
        MorningHours: Decimal;
        EveningHours: Decimal;
        IsWeekend: Boolean;
        EndTimeEvaluated: Time;
        NonWorkingDaysDates: Record "Non Working Days & Dates";

    procedure EmployeeName():Text
    var
        Emp: Record Employee;
    begin
        if Emp.Get(Rec."Employee No") then
            exit(Emp.FullName());
    end;
}

