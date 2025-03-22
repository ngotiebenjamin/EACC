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
        field(9;Paid; Boolean)
        {
           
        }
        field(10; Worth; Decimal)
        {
            
        }
        field(11;"Non-Working Day"; Boolean)
        {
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

