table 52203711 "Test Time"
{

    fields
    {
        field(1; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(2; "Start Time"; Time)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if Format("Start Time") <> '' then
                    Evaluate(StartTime, Format("Start Time", 0, '<Hours24>.<Minutes,2>.<Seconds,2>'));

                Message(Format(StrLen(Format(StartTime)) - 1));

                NewText := CopyStr(Format(StartTime), StrLen(Format(StartTime)) - 2, 2);

            end;
        }
        field(3; "End Date"; Date)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin

                if "Start Date" <> "End Date" then begin
                    Message(Format("End Date" - "Start Date"));
                end;
            end;
        }
        field(4; "End Time"; Time)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                DurationDec := "End Time" - 0T;
                Message(Format(DurationDec / 3600000));
            end;
        }
        field(5; "Start Date Time"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(6; "End Date Time"; DateTime)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                DurationInHours := ("End Date Time" - "Start Date Time") / 3600000;

                Message(Format(DurationInHours));

                if Evaluate(DurationInDecimal, Format(DurationInHours)) then
                    Message(Format(DurationInDecimal));
            end;
        }
        field(7; "Date 1"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(8; "Date Formula"; DateFormula)
        {
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                "Date 2" := CalcDate("Date Formula", "Date 1");
            end;
        }
        field(9; "Date 2"; Date)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Start Date")
        {
        }
    }

    fieldgroups
    {
    }

    var
        StartTime: Time;
        NewText: Text;
        TimeTaken: Duration;
        DurationDec: Decimal;
        DurationInHours: BigInteger;
        DurationInDecimal: Decimal;
}

