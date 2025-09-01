codeunit 52203439 "Create Accrual Calender"
{

    trigger OnRun()
    begin
    end;

    var
        DateFormulaVariable: DateFormula;

    Procedure CreateAccrualCalender(CalendarCode: Code[50]; FiscalYearStartDate: Date;FiscalYearEndDate: Date; PeriodLength: DateFormula; NoofPeriods: Integer)
    var
        AccrualPeriod: Record "Accrual Period";
        AccrualPeriodb: Record "Accrual Period";
        InvtSetup: Record "Inventory Setup";
        FiscalYearStartDate2: Date;
        FirstPeriodStartDate: Date;
        FirstPeriodLocked: Boolean;
        i: Integer;
        HideDialog: Boolean;
        ConfirmManagement: Codeunit "Confirm Management";
        CreateAndCloseQst: Label 'The new fiscal year begins before an existing fiscal year, so the new year will be closed automatically.\\Do you want to create and close the fiscal year?';
        CreateQst: Label 'After you create the new fiscal year, you cannot change its starting date.\\Do you want to create the fiscal year?';
        CurrentPeriod: Date;
        
    begin
         AccrualPeriod.Reset();
        AccrualPeriod.SetRange("Calender Code", CalendarCode);
        if AccrualPeriod.FindSet then
            AccrualPeriod.DeleteAll;
        AccrualPeriod."Starting Date" := FiscalYearStartDate;
        AccrualPeriod.TestField("Starting Date");
        AccrualPeriod.SetRange(Closed, false);
        if AccrualPeriod.Find('-') then begin
            FirstPeriodStartDate := AccrualPeriod."Starting Date";
            FirstPeriodLocked := AccrualPeriod."Date Locked";
            if (not HideDialog) and (FiscalYearStartDate < FirstPeriodStartDate) and FirstPeriodLocked then
                if not Confirm(CreateAndCloseQst, false) then
                    exit;
        end else
            if not HideDialog then
                if not Confirm(CreateQst, false) then
                    exit;
                    AccrualPeriod.Reset();
        AccrualPeriod.SetRange("Calender Code", CalendarCode);
        if AccrualPeriod.FindSet then
            AccrualPeriod.DeleteAll;

        CurrentPeriod :=CalcDate('<CM>',FiscalYearStartDate);
        while CurrentPeriod < FiscalYearEndDate do begin
            AccrualPeriod.Init;
            AccrualPeriod."Calender Code" := CalendarCode;  
            AccrualPeriod."Starting Date" :=CalcDate('<CM>',CurrentPeriod);
            AccrualPeriod.Validate("Starting Date");
            AccrualPeriod.Insert;
            CurrentPeriod := CalcDate(PeriodLength, CurrentPeriod);
        end;
    end;

    procedure IanCreateCalender(CalendarCode: Code[50]; FiscalYearStartDate: Date; PeriodLength: DateFormula; NoofPeriods: Integer)
    var
        AccrualPeriod: Record "Accrual Period";
        InvtSetup: Record "Inventory Setup";
        FiscalYearStartDate2: Date;
        FirstPeriodStartDate: Date;
        FirstPeriodLocked: Boolean;
        i: Integer;
        HideDialog: Boolean;
        ConfirmManagement: Codeunit "Confirm Management";
        CreateAndCloseQst: Label 'The new fiscal year begins before an existing fiscal year, so the new year will be closed automatically.\\Do you want to create and close the fiscal year?';
        CreateQst: Label 'After you create the new fiscal year, you cannot change its starting date.\\Do you want to create the fiscal year?';
    begin
        AccrualPeriod.Reset();
        AccrualPeriod.SetRange("Calender Code", CalendarCode);
        if AccrualPeriod.FindSet then
            AccrualPeriod.DeleteAll;
        AccrualPeriod."Starting Date" := FiscalYearStartDate;
        AccrualPeriod.TestField("Starting Date");
        AccrualPeriod.SetRange(Closed, false);
        if AccrualPeriod.Find('-') then begin
            FirstPeriodStartDate := AccrualPeriod."Starting Date";
            FirstPeriodLocked := AccrualPeriod."Date Locked";
            if (not HideDialog) and (FiscalYearStartDate < FirstPeriodStartDate) and FirstPeriodLocked then
                if not Confirm(CreateAndCloseQst, false) then
                    exit;
        end else
            if not HideDialog then
                if not Confirm(CreateQst, false) then
                    exit;

        AccrualPeriod.SetRange(Closed);
        FiscalYearStartDate2 := FiscalYearStartDate;

        for i := 1 to NoofPeriods + 1 do begin
            if (FiscalYearStartDate <= FirstPeriodStartDate) and (i = NoofPeriods + 1) then
                exit;

            AccrualPeriod.Init;
            AccrualPeriod."Calender Code" := CalendarCode;
            AccrualPeriod."Starting Date" := FiscalYearStartDate;
            AccrualPeriod.Validate("Starting Date");
            if (i = 1) or (i = NoofPeriods + 1) then begin
                AccrualPeriod."New Fiscal Year" := true;
                InvtSetup.Get;
            end;
            if (FirstPeriodStartDate = 0D) and (i = 1) then
                AccrualPeriod."Date Locked" := true;
            if (AccrualPeriod."Starting Date" < FirstPeriodStartDate) and FirstPeriodLocked then begin
                AccrualPeriod.Closed := true;
                AccrualPeriod."Date Locked" := true;
            end;
            if not AccrualPeriod.Find('=') then
                AccrualPeriod.Insert;
            FiscalYearStartDate := CalcDate(PeriodLength, FiscalYearStartDate);
        end;
    end;

    procedure DateFormulaToDays(DateFormula: DateFormula): Decimal
    var
        Days: Decimal;
        TextFormula: Text;
        StartPos: Integer;
        EndPos: Integer;
        FormulaValue: Text;
        FormulaVal: Decimal;
        UnitCode: Text;
    begin
        TextFormula := Format(DateFormula);
        StartPos := 1;
        Days := 0;

        // Parse the formula
        while StartPos <= StrLen(TextFormula) do begin
            EndPos := StartPos;
            while EndPos <= StrLen(TextFormula) do begin
                if TextFormula[EndPos] in ['0' .. '9', '+', '-'] then
                    EndPos += 1
                else
                    break;
            end;
            FormulaValue := CopyStr(TextFormula, StartPos, EndPos - StartPos);
            StartPos := EndPos + 1;
            if StartPos <= StrLen(TextFormula) then
                UnitCode := TextFormula[StartPos];
            case UnitCode of
                'D':
                    begin
                        Evaluate(FormulaVal, FormulaValue); // Days
                        Days += FormulaVal;
                    end;
                'W':
                    begin
                        Evaluate(FormulaVal, FormulaValue); // Weeks
                        Days += FormulaVal * 7;
                    end;
                'M':
                    begin
                        Evaluate(FormulaVal, FormulaValue); // Months (approximation)
                        Days += FormulaVal * 30;
                    end;
                'Y':
                    begin
                        Evaluate(FormulaVal, FormulaValue); // Years (approximation)
                        Days += FormulaVal * 365;
                    end;
            end;
            StartPos += 1;
        end;

        exit(Days);
    end;
}

