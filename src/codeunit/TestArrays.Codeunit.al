codeunit 52203486 "Test Arrays"
{

    trigger OnRun()
    begin

        Clear(Numbers);
        Counter:=1;
        while Counter < 5 do
          begin
            Numbers[Counter]:=Counter;
            Counter+=1;
          end;

        if 1 in [Numbers[Counter]] then
        Message(Format(Numbers[Counter]));
    end;

    var
        Date: Record Date;
        TheDayToday: Date;
        DaysOfWeek: Date;
        Counter: Integer;
        Numbers: array [7] of Integer;
}

