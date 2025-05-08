codeunit 52203452 "Gratuity Calculation"
{

    trigger OnRun()
    var
        EmployeeContractDetails: Record "Employee Contract Details";
    begin
        EmployeeContractDetails.Reset();
        EmployeeContractDetails.SetRange("Employee No", '50011');
        EmployeeContractDetails.FindFirst();
        IanCheckContractStatus(EmployeeContractDetails, 0, Today);
    end;

    var
        PayrollProcessing: Codeunit "Payroll Processing";

    local procedure IanCheckIfEmployeeContractExpires(EmpNo: Code[50]; PayrollDate: Date): Decimal
    var
        Employee: Record Employee;
        EmployeeContractDetails: Record "Employee Contract Details";
        GetMonths: Boolean;
        EmployementContracts: Record "Employment Contract";
        PayrollEndMonth: Date;
        ContractHalfwayDate: Date;
    begin
        PayrollEndMonth := CalcDate('CM', PayrollDate);
        if Employee.Get(EmpNo) then begin
            if (not Employee."Long Term") or (Employee."Dont Pay Gratuity") then
                exit(0);
            EmployeeContractDetails.Reset();
            EmployeeContractDetails.SetRange("Employee No", Employee."No.");
            EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
            EmployeeContractDetails.SetFilter("Contract End Date", '>=', PayrollEndMonth);
            if EmployeeContractDetails.Findlast() then begin
                repeat
                    if (EmployeeContractDetails."Contract End Date" <> 0D) then begin
                        if (Date2DMY(PayrollDate, 2) = Date2DMY(EmployeeContractDetails."Contract End Date", 2)) and (Date2DMY(PayrollDate, 3) = Date2DMY(EmployeeContractDetails."Contract End Date", 3)) then begin
                            exit((EmployeeContractDetails."Contract End Date" - EmployeeContractDetails."Contract Start Date") / 30.33)
                        end else begin
                            EmployementContracts.Reset();
                            EmployementContracts.SetRange(Code, EmployeeContractDetails."Contract Code");
                            EmployementContracts.SetRange("Half Way Gratuity", true);
                            if EmployementContracts.FindFirst() then begin
                                ContractHalfwayDate := EmployeeContractDetails."Contract Start Date" + ((EmployeeContractDetails."Contract End Date" - EmployeeContractDetails."Contract Start Date") / 2);
                                exit((ContractHalfwayDate - EmployeeContractDetails."Contract Start Date") / 30.33)
                            end else begin
                                exit(0);
                            end;
                        end;
                            exit(0)
                    end;
                until EmployeeContractDetails.Next = 0;
            end;
        end;
    end;

    local procedure IanCalculateTotalBasicAmount(EmpNo: Code[50]; NoOfMonths: Decimal): Decimal
    var
        PayrollSalaryCard: Record "Payroll Salary Card";
        SubTotal: Decimal;
    begin

        if PayrollSalaryCard.Get(EmpNo) then
            exit(Round(PayrollSalaryCard."Basic Pay" * NoOfMonths));
    end;

    procedure IanCalculateGratuityAmount(EmpNo: Code[50]; PayrollPeriod: Date): Decimal
    var
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        TotalBasicPayAmount: Decimal;
        PayrollVitalSetup: Record "Payroll Vital Setup";
        EmployeeContractDetails: Record "Employee Contract Details";
        PayrollPeriods: Record "Payroll Periods";
        MonthsBefore2020: Decimal;
        First3Months: Decimal;
        Last9Months: Decimal;
        MonthsForCurrentPeriod: Decimal;
        GratuityAmount: Decimal;
        GratuityPaye: Decimal;
    begin

        if not IanCheckIfEmployementContractExpires(EmpNo, PayrollPeriod) then
            exit;

        GratuityAmount := 0;
        GratuityPaye := 0;
        GetGratuityPerYear(EmpNo, PayrollPeriod, GratuityAmount, GratuityPaye);
        if GratuityAmount > 0 then
            InsertGratuityCodetoEmployeeTransaction(EmpNo, PayrollPeriod, GetGratuityCode(), GratuityAmount);
        if GratuityPaye > 0 then
            InsertGratuityCodetoEmployeeTransaction(EmpNo, PayrollPeriod, GetGratuityPayeCode(), GratuityPaye);
    end;
    //Get Gratuity and Group the per year
    Procedure GetGratuityPerYear(EmpNo: Code[20]; PayPeriod: Date; var GratuityAmount: Decimal; var GratuityPaye: Decimal)
    var
        GratuityPayments: Record "Gratuity Payments";
        GratuityPaymentsB: Record "Gratuity Payments";
        YearlyGratuity: Dictionary of [Integer, Decimal];
        GratuityPerYear: Record "Gratuity Per Year" Temporary;
        MonthEndDate: Date;
        YEAR: Integer;
        P9Years: Record "P9 Years";
        TaxAmount: Decimal;
        TaxTable: Code[10];
    begin
        Clear(GratuityPerYear);
        MonthEndDate := CalcDate('CM', PayPeriod);
        GratuityPaymentsB.Reset();
        GratuityPaymentsB.Setfilter("Payroll Period", '<=%1', MonthEndDate);
        GratuityPaymentsB.SetRange("Employee No.", EmpNo);
        GratuityPaymentsB.SetRange(Paid, false);
        GratuityPaymentsB.Setfilter("Gratuity Amount", '>%1', 0);
        if GratuityPaymentsB.FindSet() then begin
            repeat
                YEAR := Date2DMY(GratuityPaymentsB."Payroll Period", 3);
                if not YearlyGratuity.ContainsKey(Year) then
                    YearlyGratuity.Add(Year, 0);
                if GratuityPerYear.Get(Year) then begin
                    GratuityPerYear.Amount += GratuityPaymentsB."Gratuity Amount";
                    GratuityPerYear.Modify(true);
                end else begin
                    GratuityPerYear.Init;
                    GratuityPerYear.Year := Year;
                    GratuityPerYear.Amount += GratuityPaymentsB."Gratuity Amount";
                    GratuityPerYear.Insert();
                end;
            until GratuityPaymentsB.Next = 0;
        end;
        TaxAmount := 0;
        GratuityAmount := 0;
        GratuityPerYear.Reset();
        if GratuityPerYear.FindSet() then begin
            repeat
                P9Years.Get(GratuityPerYear.Year);
                TaxTable := P9Years."Tax Table";
                GratuityPaye += GetBracketTable(TaxTable, GratuityPerYear.Amount);
                GratuityAmount += GratuityPerYear.Amount;
            until GratuityPerYear.Next = 0;
        end;
        //GratuityPaye := TaxAmount;
    end;

    Procedure GetBracketTable(TableCode: Code[10]; BaseAmount: Decimal) TableAmount: Decimal
    var
        BracketTable: Record "Bracket Lines";
        ProcessPayroll: Codeunit "Payroll Processing";
    begin
        TableAmount := 0;
        BracketTable.Reset();
        BracketTable.SetCurrentKey("Lower Limit");
        BracketTable.SETRANGE(BracketTable."Table Code", TableCode);
        IF BracketTable.FINDSet() THEN BEGIN
            REPEAT
                IF ((BaseAmount >= BracketTable."Lower Limit") AND (BaseAmount < BracketTable."Upper Limit")) THEN BEGIN
                    if BracketTable.Type = BracketTable.Type::Amount then
                        TableAmount := TableAmount + BracketTable.Amount
                    else
                        TableAmount := TableAmount + (BaseAmount - BracketTable."Lower Limit") * BracketTable.Amount / 100;
                END ELSE
                    IF (BaseAmount >= BracketTable."Upper Limit") THEN BEGIN
                        if BracketTable.Type = BracketTable.Type::Amount then
                            TableAmount := TableAmount + BracketTable.Amount
                        else
                            TableAmount := TableAmount + (BracketTable."Upper Limit" - BracketTable."Lower Limit") * BracketTable.Amount / 100;
                    END;
            UNTIL BracketTable.NEXT = 0;
        END;
        exit(ProcessPayroll.PayrollRounding(TableAmount))
    end;
    Procedure GetCurrentContractMonths(ContractStartDate: Date; ContractEndDate: Date): Decimal
    var
        ContractStartMonth: Integer;
        ContractStartYear: Integer;
        FirstMonthProrated: Decimal;
        LastMonthProrated: Decimal;
        TheYearToday: Integer;
        FirstMonthDays: Integer;
        GratuityAmount: Decimal;
        TheMonthToday: Integer;
        CovidPeriodAmount: Decimal;
        CovidPeriodTaxablePay: Decimal;
        IsMonthOneFull: Boolean;
        IsLastMonthFull: Boolean;
        FirstMonth: Integer;
        HalfMonth: Decimal;
        NoofMonths: Integer;
        Months: Decimal;
        begin
      Months := 0;
      Months := ((DATE2DMY(ContractEndDate, 3) - DATE2DMY(ContractStartDate, 3))*12)+
                (DATE2DMY(ContractEndDate, 2) - DATE2DMY(ContractStartDate, 2));
                EXIT(Months);
        end;

    procedure IanGratuityAmountOnExit(EmployeeExit: Record "Employee Exit"): Decimal
    var
        Employee: Record Employee;
        PayrollSalaryCard: Record "Payroll Salary Card";
        BasicPayAmount: Decimal;
        EmployeeContractDetails: Record "Employee Contract Details";
        DaysToProrate: Integer;
        AmountProrated: Decimal;
        PayrollVitalSetup: Record "Payroll Vital Setup";
        HumanResourcesSetup: Record "Human Resources Setup";
        MonthsWorked: Decimal;
        GratuityAmount: Decimal;
    begin
        if Employee.Get(EmployeeExit."Employee No") then
            if not Employee."Long Term" then
                exit;


        PayrollSalaryCard.Get(EmployeeExit."Employee No");
        BasicPayAmount := PayrollSalaryCard."Basic Pay";

        EmployeeContractDetails.SetRange("Employee No", EmployeeExit."Employee No");
        EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
        EmployeeContractDetails.findfirst();


        PayrollVitalSetup.Get;
        PayrollVitalSetup.TestField("Gratuity %");
        EmployeeContractDetails."Contract End Date" := CalcDate(EmployeeContractDetails."Contract Period", EmployeeContractDetails."Contract Start Date");
        EmployeeContractDetails.Modify(true);
        DaysToProrate := Date2DMY(EmployeeContractDetails."Contract End Date", 2) - Date2DMY(CalcDate('-CM', EmployeeContractDetails."Contract End Date"), 2);
        if DaysToProrate >= 22 then
            DaysToProrate := 22
        else
            DaysToProrate := DaysToProrate;

        AmountProrated := ((DaysToProrate / 22) * BasicPayAmount) * (PayrollVitalSetup."Gratuity %" / 100);

        MonthsWorked := (CalcDate('-CM', EmployeeContractDetails."Contract End Date") - EmployeeContractDetails."Contract Start Date") / 12;

        GratuityAmount := (MonthsWorked * BasicPayAmount) * (PayrollVitalSetup."Gratuity %" / 100);

        exit(AmountProrated + GratuityAmount);
    end;

    procedure IanLeaveAllowanceOnExit(EmployeeExit: Record "Employee Exit"): Decimal
    var
        Employee: Record Employee;
        PayrollSalaryCard: Record "Payroll Salary Card";
        BasicPayAmount: Decimal;
        EmployeeContractDetails: Record "Employee Contract Details";
        DaysToProrate: Integer;
        LeaveBalance: Decimal;
        PayrollVitalSetup: Record "Payroll Vital Setup";
        HumanResourcesSetup: Record "Human Resources Setup";
        MonthsWorked: Integer;
        LeaveALlowance: Decimal;
    begin
        if Employee.Get(EmployeeExit."Employee No") then
            if not Employee."Long Term" then
                exit;


        PayrollSalaryCard.Get(EmployeeExit."Employee No");
        BasicPayAmount := PayrollSalaryCard."Basic Pay";


        PayrollVitalSetup.Get;
        PayrollVitalSetup.TestField("Gratuity %");

        Employee.CalcFields("Annual Leave Balance");

        LeaveBalance := Employee."Annual Leave Balance";

        LeaveALlowance := (BasicPayAmount / 22) * LeaveBalance;

        exit(LeaveALlowance);
    end;

    local procedure IanCheckContractStatus(var EmployeeContractDetails: Record "Employee Contract Details"; BasicPay: Decimal; PayPeriod: Date)
    var
        ContractStartMonth: Integer;
        ContractStartYear: Integer;
        FirstMonthProrated: Decimal;
        LastMonthProrated: Decimal;
        TheYearToday: Integer;
        FirstMonthDays: Integer;
        GratuityAmount: Decimal;
        TheMonthToday: Integer;
        CovidPeriodAmount: Decimal;
        CovidPeriodTaxablePay: Decimal;
        IsMonthOneFull: Boolean;
        IsLastMonthFull: Boolean;
        FirstMonth: Integer;
        HalfMonth: Decimal;
        NoofMonths: Integer;
    begin
        ContractStartMonth := Date2DMY(EmployeeContractDetails."Contract Start Date", 2);
        ContractStartYear := Date2DMY(EmployeeContractDetails."Contract Start Date", 3);
        FirstMonthDays := Date2DMY(CalcDate('CM', EmployeeContractDetails."Contract End Date"), 1);
        TheMonthToday := ContractStartMonth + 1;
        TheYearToday := ContractStartYear;
        HalfMonth := Round((FirstMonthDays / 2), 1, '=');
        FirstMonth := Date2DMY(EmployeeContractDetails."Contract Start Date", 1);
        if FirstMonth < HalfMonth then
            IsMonthOneFull := true;
        while (TheMonthToday <= 12) and (TheYearToday < (Date2DMY(PayPeriod, 3))) do begin
            NoofMonths += 1;
            TheMonthToday += 1;
            if TheMonthToday = 12 then begin
                TheYearToday += 1;
                TheMonthToday := 1;
            end;
            if (TheMonthToday = 4) and (TheYearToday = 2020) then begin
                TheMonthToday := 1;
                TheYearToday := 2021;
            end;
        end;
        if IsMonthOneFull then
            NoofMonths += 1;
    end;

    local procedure IanCheckIfEmployementContractExpires(EmpNo: Code[50]; PayrollDate: Date): Boolean
    var
        Employee: Record Employee;
        EmployeeContractDetails: Record "Employee Contract Details";
        GetMonths: Boolean;
        PayrollPeriods: Record "Payroll Periods";
        EmployementContracts: Record "Employment Contract";
        ContractHalfwayDate: Date;
        ContractDays: Integer;
        ContractDays2: Integer;
        ContractDaysDec: Decimal;
    begin
        if Employee.Get(EmpNo) then begin
            PayrollPeriods.Get(PayrollDate);
            PayrollDate := CalcDate('-1M', PayrollDate);
            if (not Employee."Long Term") or (Employee."Dont Pay Gratuity") then
                exit(false);
            EmployeeContractDetails.Reset();
            EmployeeContractDetails.SetRange("Employee No", Employee."No.");
            EmployeeContractDetails.SetFilter("Contract End Date", '%1..%2', CalcDate('-1M', PayrollPeriods."Start Date"), PayrollPeriods."End Date");
            if EmployeeContractDetails.FindFirst() then
                exit(true)
            else begin
                EmployeeContractDetails.Reset();
                EmployeeContractDetails.SetRange("Employee No", Employee."No.");
                EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
                if EmployeeContractDetails.FindFirst() then begin
                    EmployementContracts.Reset();
                    EmployementContracts.SetRange(Code, EmployeeContractDetails."Contract Code");
                    EmployementContracts.SetRange("Half Way Gratuity", true);
                    if EmployementContracts.FindFirst() then begin
                        ContractDays := EmployeeContractDetails."Contract End Date" - EmployeeContractDetails."Contract Start Date";
                        ContractDaysDec := ROUND(ContractDays/2,1,'>');

                        ContractHalfwayDate := EmployeeContractDetails."Contract Start Date" + ContractDaysDec;
                        if (ContractHalfwayDate >= PayrollPeriods."Start Date") and (ContractHalfwayDate <= PayrollPeriods."End Date") then begin
                            exit(true)
                        end else begin
                            exit(false);
                        end;
                    end
                    else
                exit(false);
                END;

            end;
            exit(false);

        end;
        //      BEGIN
        //        REPEAT
        //          IF (EmployeeContractDetails."Contract End Date"<>0D) THEN
        //            BEGIN
        //              IF (DATE2DMY(PayrollDate,2)=DATE2DMY(EmployeeContractDetails."Contract End Date",2)) AND (DATE2DMY(PayrollDate,3)=DATE2DMY(EmployeeContractDetails."Contract End Date",3)) THEN
        //                BEGIN
        //                  EXIT(TRUE)
        //              END ELSE
        //                EXIT(FALSE)
        //            END;
        //          UNTIL EmployeeContractDetails.NEXT=0;
        //       END;
        //  END;
    end;

    procedure IanGetEmployeePaye(curTaxablePay: Decimal; IsSecondaryEmployee: Boolean; NoOfMonths: Decimal) PAYE: Decimal
    var
        prPAYE: Record "Historical PAYE Matrix";
        curTempAmount: Decimal;
        KeepCount: Integer;
        TempPAYEMatrix: Record "Temp PAYE Matrix";
    begin
        KeepCount := 0;
        TempPAYEMatrix.Reset();
        TempPAYEMatrix.DeleteAll;

        prPAYE.Reset();
        if prPAYE.FindSet then begin
            repeat
                TempPAYEMatrix.Init;
                TempPAYEMatrix.TransferFields(prPAYE);
                TempPAYEMatrix."PAYE Tier" := prPAYE."PAYE Tier" * Round(NoOfMonths, 1, '<');
                TempPAYEMatrix.Insert();
            until prPAYE.Next = 0;
        end;

        TempPAYEMatrix.Reset();
        if TempPAYEMatrix.FindFirst() then begin
            if curTaxablePay < TempPAYEMatrix."PAYE Tier" then exit;
            repeat
                KeepCount += 1;
                curTempAmount := curTaxablePay;
                if curTaxablePay = 0 then exit;
                if KeepCount = TempPAYEMatrix.Count then   //this is the last record or loop
                    curTaxablePay := curTempAmount
                else
                    if curTempAmount >= TempPAYEMatrix."PAYE Tier" then
                        curTempAmount := TempPAYEMatrix."PAYE Tier"
                    else
                        curTempAmount := curTempAmount;

                PAYE := PAYE + (curTempAmount * (TempPAYEMatrix.Rate / 100));

                curTaxablePay := curTaxablePay - curTempAmount;
            until TempPAYEMatrix.Next = 0;
        end;
    end;

   

    local procedure IanCountMonthsBefore2020(var EmployeeContractDetails: Record "Employee Contract Details"; BasicPay: Decimal; PayPeriod: Date): Decimal
    var
        ContractStartMonth: Integer;
        ContractStartYear: Integer;
        FirstMonthProrated: Decimal;
        LastMonthProrated: Decimal;
        TheYearToday: Integer;
        FirstMonthDays: Integer;
        GratuityAmount: Decimal;
        TheMonthToday: Integer;
        CovidPeriodAmount: Decimal;
        CovidPeriodTaxablePay: Decimal;
        IsMonthOneFull: Boolean;
        IsLastMonthFull: Boolean;
        FirstMonth: Integer;
        HalfMonth: Decimal;
        NoofMonths: Integer;
        WorkingDaysCount: Integer;
        Date: Record Date;
    begin
        if (Date2DMY(EmployeeContractDetails."Contract Start Date", 3) >= 2020) then// AND (DATE2DMY(EmployeeContractDetails."Contract Start Date",1)>1) THEN
            exit;
        ContractStartMonth := Date2DMY(EmployeeContractDetails."Contract Start Date", 2);
        ContractStartYear := Date2DMY(EmployeeContractDetails."Contract Start Date", 3);
        FirstMonthDays := Date2DMY(CalcDate('CM', EmployeeContractDetails."Contract Start Date"), 1);
        if FirstMonthDays <> 1 then
            TheMonthToday := ContractStartMonth + 1
        else
            TheMonthToday := ContractStartMonth;
        WorkingDaysCount := 0;
        Date.Reset();
        Date.SetFilter("Period Start", '%1..%2', EmployeeContractDetails."Contract Start Date", CalcDate('CM', EmployeeContractDetails."Contract Start Date"));
        Date.SetRange("Period Type", Date."Period Type"::Date);
        if Date.FindSet then begin
            repeat
                if not (Date."Period Name" in ['Saturday', 'Sunday']) then
                    WorkingDaysCount += 1;
            until Date.Next = 0;
        end;

        TheYearToday := ContractStartYear;
        HalfMonth := Round(WorkingDaysCount / 22);
        FirstMonth := Date2DMY(EmployeeContractDetails."Contract Start Date", 2);
        //TheMonthToday+=1;
        while (TheMonthToday <= 12) and (TheYearToday < 2020) do begin

            NoofMonths += 1;
            TheMonthToday += 1;
            if TheMonthToday = 13 then begin
                TheYearToday += 1;
                TheMonthToday := 1;
            end;
        end;
        exit(NoofMonths + HalfMonth);
    end;

    local procedure IanCountMonthsForCurrentYear(PayPeriod: Date; ContractEndDate: Date): Decimal
    var
        ContractStartMonth: Integer;
        ContractStartYear: Integer;
        FirstMonthProrated: Decimal;
        LastMonthProrated: Decimal;
        TheYearToday: Integer;
        FirstMonthDays: Integer;
        GratuityAmount: Decimal;
        TheMonthToday: Integer;
        CovidPeriodAmount: Decimal;
        CovidPeriodTaxablePay: Decimal;
        IsMonthOneFull: Boolean;
        IsLastMonthFull: Boolean;
        FirstMonth: Integer;
        HalfMonth: Decimal;
        NoofMonths: Integer;
    begin

        if Date2DMY(ContractEndDate, 1) <> Date2DMY(CalcDate('CM', ContractEndDate), 1) then
            exit(Round((Date2DMY(ContractEndDate, 2) - 1) + (Date2DMY(ContractEndDate, 1) / Date2DMY(CalcDate('CM', PayPeriod), 1))))
        else
            exit(Date2DMY(ContractEndDate, 2));
    end;

    local procedure IanCalculateGratuity(Bpay: Decimal; MonthsBefore2020: Decimal; MonthsOn2020: Decimal; MonthsAfter2020: Decimal; MonthsForCurrentPeriod: Decimal; First3Months: Decimal; Last9Months: Decimal): Decimal
    var
        IanTaxGratuity: Integer;
    begin

        exit((Bpay * MonthsBefore2020) + (Bpay * Last9Months) + (Bpay * First3Months) + (Bpay * MonthsAfter2020) + (Bpay * MonthsForCurrentPeriod));
    end;

    local procedure IanSubjectGratuityToTax(EmpNo: Code[20]; MonthsBefore2020: Decimal; BasiPay: Decimal; MonthsWithin3Months: Decimal; MonthsWithin9Months: Decimal): Decimal
    var
        PayeBefore2020: Decimal;
        PayeFirst3Months: Decimal;
        PayeonLast9Months: Decimal;
        PayeAfter2020: Decimal;
        TaxablePayBefore2020: Decimal;
        TaxablePayFirs3Months: Decimal;
        TaxablePayLast9Months: Decimal;
        TaxPaidBefore2020: Decimal;
        TaxPaidFirst3Months: Decimal;
        TaxPaidLast9Months: Decimal;
        GratuityBefore2020: Decimal;
        GratuityFirst3Months: Decimal;
        GratuityLast9Months: Decimal;
        PayrollVitalSetup: Record "Payroll Vital Setup";
        DataMonthsBefore2020: Integer;
        DataMonths3Months: Integer;
        DataMonths9Months: Integer;
    begin
        PayrollVitalSetup.Get;
        TaxablePayBefore2020 := IanGetTaxableBefore2020(EmpNo);
        TaxablePayFirs3Months := IanGetTaxableOnFirst3Months(EmpNo);
        TaxablePayLast9Months := IanGetTaxableIn2020(EmpNo);
        TaxPaidBefore2020 := IanGetPayeBefore2020(EmpNo);
        TaxPaidFirst3Months := IanGetPayeIn2020First3Months(EmpNo);
        TaxPaidLast9Months := IanGetPayeIn2020(EmpNo);
        DataMonthsBefore2020 := IanGetDataBefore2020(EmpNo);
        DataMonths3Months := IanGetDataOnFirst3Months(EmpNo);
        DataMonths9Months := IanGetDataInLast92020(EmpNo);
        GratuityBefore2020 := IanGetGratuityBefore2020(MonthsBefore2020, BasiPay) * (PayrollVitalSetup."Gratuity %" / 100);
        GratuityFirst3Months := IanGetGratuityFirst3Months(BasiPay, MonthsWithin3Months) * (PayrollVitalSetup."Gratuity %" / 100);
        GratuityLast9Months := IanGetGratuityLast9Months(BasiPay, MonthsWithin9Months) * (PayrollVitalSetup."Gratuity %" / 100);
        PayeBefore2020 := IanGetEmployeePaye(TaxablePayBefore2020 + GratuityBefore2020, false, DataMonthsBefore2020);
        PayeFirst3Months := IanGetEmployeePaye(TaxablePayFirs3Months + GratuityFirst3Months, false, DataMonths3Months);
        //ERROR(FORMAT(GratuityFirst3Months));
        //ERROR(FORMAT(TaxPaidLast9Months));//-TaxPaidLast9Months-(2400*DataMonths9Months))));//-(2400*ROUND(MonthsWithin9Months,1,'<'))));
        exit(((PayeBefore2020 - (1408 * DataMonthsBefore2020)) - TaxPaidBefore2020) + ((PayeFirst3Months - (1408 * DataMonths3Months)) - TaxPaidFirst3Months) +
                ((PayeonLast9Months - (2400 * DataMonths9Months)) - TaxPaidLast9Months));
    end;

    local procedure IanGetTaxableBefore2020(EmpNo: Code[20]): Decimal
    var
        PayrollHistoricalData: Record "Payroll Historical Data";
        TaxablePayBefore2020: Decimal;
        TaxablePayon2020: Decimal;
    begin
        PayrollHistoricalData.Reset();
        PayrollHistoricalData.SetRange("Employee No", EmpNo);
        PayrollHistoricalData.SetFilter("Period Year", '<%1', 2020);
        if PayrollHistoricalData.FindSet then begin
            PayrollHistoricalData.CalcSums("Taxable Pay");
            TaxablePayBefore2020 := PayrollHistoricalData."Taxable Pay";
        end;

        exit(TaxablePayBefore2020);
    end;

    local procedure IanGetTaxableIn2020(EmpNo: Code[20]): Decimal
    var
        PayrollHistoricalData: Record "Payroll Historical Data";
        TaxablePayBefore2020: Decimal;
        TaxablePayon2020: Decimal;
    begin
        PayrollHistoricalData.Reset();
        PayrollHistoricalData.SetRange("Employee No", EmpNo);
        PayrollHistoricalData.SetFilter("Period Year", '=%1', 2020);
        PayrollHistoricalData.SetFilter("Period Month", '>%1', 3);
        if PayrollHistoricalData.FindSet then begin
            PayrollHistoricalData.CalcSums("Taxable Pay");
            TaxablePayon2020 := PayrollHistoricalData."Taxable Pay";
        end;

        exit(TaxablePayon2020);
    end;

    local procedure IanGetPayeBefore2020(EmpNo: Code[20]): Decimal
    var
        PayrollHistoricalData: Record "Payroll Historical Data";
        TaxablePayBefore2020: Decimal;
        TaxablePayon2020: Decimal;
    begin
        PayrollHistoricalData.Reset();
        PayrollHistoricalData.SetRange("Employee No", EmpNo);
        PayrollHistoricalData.SetFilter("Period Year", '<%1', 2020);
        if PayrollHistoricalData.FindSet then begin
            PayrollHistoricalData.CalcSums(Paye);
            TaxablePayBefore2020 := PayrollHistoricalData.Paye;
        end;


        exit(TaxablePayBefore2020);
    end;

    local procedure IanGetPayeIn2020(EmpNo: Code[20]): Decimal
    var
        PayrollHistoricalData: Record "Payroll Historical Data";
        TaxablePayBefore2020: Decimal;
        TaxablePayon2020: Decimal;
    begin
        PayrollHistoricalData.Reset();
        PayrollHistoricalData.SetRange("Employee No", EmpNo);
        PayrollHistoricalData.SetFilter("Period Year", '=%1', 2020);
        PayrollHistoricalData.SetFilter("Period Month", '>%1', 3);
        if PayrollHistoricalData.FindSet then begin
            PayrollHistoricalData.CalcSums(Paye);
            TaxablePayon2020 := PayrollHistoricalData.Paye;
        end;

        exit(TaxablePayon2020);
    end;



    local procedure IanGetGratuityBefore2020(Months: Decimal; BasicPay: Decimal): Decimal
    begin
        exit(Months * BasicPay);
    end;

    local procedure IanGetGratuityFirst3Months(BasicPay: Decimal; Months: Decimal): Decimal
    begin
        exit(BasicPay * Months);
    end;

    local procedure IanGetGratuityLast9Months(BasicPay: Decimal; Months: Decimal): Decimal
    begin
        exit(BasicPay * Months);
    end;

    local procedure IanGetTaxableOnFirst3Months(EmpNo: Code[20]): Decimal
    var
        PayrollHistoricalData: Record "Payroll Historical Data";
        TaxablePayBefore2020: Decimal;
        TaxablePayon2020: Decimal;
    begin

        PayrollHistoricalData.Reset();
        PayrollHistoricalData.SetRange("Employee No", EmpNo);
        PayrollHistoricalData.SetFilter("Period Year", '=%1', 2020);
        PayrollHistoricalData.SetFilter("Period Month", '<=%1', 3);
        if PayrollHistoricalData.FindSet then begin
            PayrollHistoricalData.CalcSums("Taxable Pay");
            TaxablePayon2020 := PayrollHistoricalData."Taxable Pay";
        end;

        exit(TaxablePayon2020);
    end;

    local procedure IanGetPayeIn2020First3Months(EmpNo: Code[20]): Decimal
    var
        PayrollHistoricalData: Record "Payroll Historical Data";
        TaxablePayBefore2020: Decimal;
        TaxablePayon2020: Decimal;
    begin
        PayrollHistoricalData.Reset();
        PayrollHistoricalData.SetRange("Employee No", EmpNo);
        PayrollHistoricalData.SetFilter("Period Year", '=%1', 2020);
        PayrollHistoricalData.SetFilter("Period Month", '<=%1', 3);
        if PayrollHistoricalData.FindSet then begin
            PayrollHistoricalData.CalcSums(Paye);
            TaxablePayon2020 := PayrollHistoricalData.Paye;
        end;

        exit(TaxablePayon2020);
    end;

    procedure IanReturnEvaluatedPayeOnGratuity(EmpNo: Code[50]; PayrollPeriod: Date; CurrentBasicPayAmount: Decimal): Decimal
    var
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        TotalBasicPayAmount: Decimal;
        PayrollVitalSetup: Record "Payroll Vital Setup";
        EmployeeContractDetails: Record "Employee Contract Details";
        MonthsBefore2020: Decimal;
        MonthsWithin3Months: Decimal;
        MonthsWithin9Months: Decimal;
        PayrollPeriods: Record "Payroll Periods";
    begin
        if not IanCheckIfEmployementContractExpires(EmpNo, PayrollPeriod) then
            exit;
        PayrollPeriods.Get(PayrollPeriod);
        EmployeeContractDetails.Reset();
        EmployeeContractDetails.SetRange("Employee No", EmpNo);
        EmployeeContractDetails.SetCurrentKey("Line No");
        EmployeeContractDetails.SetAscending("Line No", true);
        EmployeeContractDetails.SetFilter("Contract End Date", '%1..%2', CalcDate('-1M', PayrollPeriods."Start Date"), PayrollPeriods."End Date");
        EmployeeContractDetails.FindLast;
        MonthsBefore2020 := IanCountMonthsBefore2020(EmployeeContractDetails, CurrentBasicPayAmount, PayrollPeriod);
        if MonthsBefore2020 > 0 then begin
            MonthsWithin3Months := 3;
            MonthsWithin9Months := 9;
        end;
        if MonthsBefore2020 = 0 then begin
            MonthsWithin3Months := IanCountMonthsWithin2020Last3Month(EmployeeContractDetails, CurrentBasicPayAmount, PayrollPeriod);
            MonthsWithin9Months := IanCountMonthsWithin2020Last9Month(EmployeeContractDetails, CurrentBasicPayAmount, PayrollPeriod);
        end;
        TotalBasicPayAmount := IanSubjectGratuityToTax(EmpNo, MonthsBefore2020, CurrentBasicPayAmount, MonthsWithin3Months, MonthsWithin9Months);
        exit(TotalBasicPayAmount);
    end;

    procedure IanGetGratuityForCurrentPeriod(BasicPay: Decimal; Months: Decimal; EmpNo: Code[20]; PayrollPeriod: Date): Decimal
    var
        PayrollVitalSetup: Record "Payroll Vital Setup";
        EmployeeContractDetails: Record "Employee Contract Details";
        PayrollPeriods: Record "Payroll Periods";
    begin
        if not IanCheckIfEmployementContractExpires(EmpNo, PayrollPeriod) then
            exit;


        PayrollPeriods.Get(PayrollPeriod);
        EmployeeContractDetails.Reset();
        EmployeeContractDetails.SetRange("Employee No", EmpNo);
        EmployeeContractDetails.SetCurrentKey("Line No");
        EmployeeContractDetails.SetAscending("Line No", true);
        EmployeeContractDetails.SetFilter("Contract End Date", '%1..%2', CalcDate('-1M', PayrollPeriods."Start Date"), PayrollPeriods."End Date");
        EmployeeContractDetails.FindLast;

        Months := IanCountMonthsForCurrentYear(PayrollPeriod, EmployeeContractDetails."Contract End Date");

        PayrollVitalSetup.Get;

        exit(Months * BasicPay * (PayrollVitalSetup."Gratuity %" / 100));
    end;

    local procedure IanCountMonthsWithin2020Last9Month(var EmployeeContractDetails: Record "Employee Contract Details"; BasicPay: Decimal; PayPeriod: Date): Decimal
    var
        ContractStartMonth: Integer;
        ContractStartYear: Integer;
        FirstMonthProrated: Decimal;
        LastMonthProrated: Decimal;
        TheYearToday: Integer;
        FirstMonthDays: Integer;
        GratuityAmount: Decimal;
        TheMonthToday: Integer;
        CovidPeriodAmount: Decimal;
        CovidPeriodTaxablePay: Decimal;
        IsMonthOneFull: Boolean;
        IsLastMonthFull: Boolean;
        FirstMonth: Integer;
        HalfMonth: Decimal;
        NoofMonths: Integer;
        StartCount: Integer;
        WorkingDaysCount: Integer;
        Date: Record Date;
    begin
        if (Date2DMY(EmployeeContractDetails."Contract Start Date", 3) <> 2020) then
            exit;

        ContractStartMonth := Date2DMY(EmployeeContractDetails."Contract Start Date", 2);
        ContractStartYear := Date2DMY(EmployeeContractDetails."Contract Start Date", 3);
        FirstMonthDays := Date2DMY(CalcDate('CM', EmployeeContractDetails."Contract Start Date"), 1);
        TheMonthToday := ContractStartMonth + 1;
        TheYearToday := ContractStartYear;
        WorkingDaysCount := 0;
        Date.Reset();
        Date.SetFilter("Period Start", '%1..%2', EmployeeContractDetails."Contract Start Date", CalcDate('CM', EmployeeContractDetails."Contract Start Date"));
        Date.SetRange("Period Type", Date."Period Type"::Date);
        if Date.FindSet then begin
            repeat
                if not (Date."Period Name" in ['Saturday', 'Sunday']) then
                    WorkingDaysCount += 1;
            until Date.Next = 0;
        end;
        HalfMonth := Round(WorkingDaysCount / 22);
        if Date2DMY(EmployeeContractDetails."Contract Start Date", 2) in [1, 2, 3] then
            exit(9);
        FirstMonth := Date2DMY(EmployeeContractDetails."Contract Start Date", 1);
        if FirstMonth = 1 then
            HalfMonth := 1;
        while (TheMonthToday <= 12) and (TheYearToday < 2021) do begin
            NoofMonths += 1;
            TheMonthToday += 1;
        end;
        exit(NoofMonths + HalfMonth);
    end;

    local procedure IanCountMonthsWithin2020Last3Month(var EmployeeContractDetails: Record "Employee Contract Details"; BasicPay: Decimal; PayPeriod: Date): Decimal
    var
        ContractStartMonth: Integer;
        ContractStartYear: Integer;
        FirstMonthProrated: Decimal;
        LastMonthProrated: Decimal;
        TheYearToday: Integer;
        FirstMonthDays: Integer;
        GratuityAmount: Decimal;
        TheMonthToday: Integer;
        CovidPeriodAmount: Decimal;
        CovidPeriodTaxablePay: Decimal;
        IsMonthOneFull: Boolean;
        IsLastMonthFull: Boolean;
        FirstMonth: Integer;
        HalfMonth: Decimal;
        NoofMonths: Decimal;
        WorkingDaysCount: Decimal;
        Date: Record Date;
    begin
        if (Date2DMY(EmployeeContractDetails."Contract Start Date", 3) <> 2020) then
            exit;

        if Date2DMY(EmployeeContractDetails."Contract Start Date", 2) in [4, 5, 6, 7, 8, 9, 10, 11, 12] then
            exit;
        ContractStartMonth := Date2DMY(EmployeeContractDetails."Contract Start Date", 2);
        ContractStartYear := Date2DMY(EmployeeContractDetails."Contract Start Date", 3);
        FirstMonthDays := Date2DMY(CalcDate('-CM', EmployeeContractDetails."Contract Start Date"), 1);

        TheMonthToday := ContractStartMonth;
        TheYearToday := ContractStartYear;
        Date.Reset();
        Date.SetFilter("Period Start", '%1..%2', EmployeeContractDetails."Contract Start Date", CalcDate('CM', EmployeeContractDetails."Contract Start Date"));
        Date.SetRange("Period Type", Date."Period Type"::Date);
        if Date.FindSet then begin
            repeat
                if not (Date."Period Name" in ['Saturday', 'Sunday']) then
                    WorkingDaysCount += 1;
            until Date.Next = 0;
        end;
        HalfMonth := Round(WorkingDaysCount / 22);
        FirstMonth := Date2DMY(EmployeeContractDetails."Contract Start Date", 1);
        if FirstMonth = 1 then
            HalfMonth := 0;
        if FirstMonth <> 1 then
            TheMonthToday += 1
        else
            TheMonthToday := 1;
        while (TheMonthToday <= 3) do begin
            NoofMonths += 1;
            TheMonthToday += 1;
        end;
        exit(NoofMonths + HalfMonth);
    end;

    local procedure IanGetDataOnFirst3Months(EmpNo: Code[20]): Decimal
    var
        PayrollHistoricalData: Record "Payroll Historical Data";
        TaxablePayBefore2020: Decimal;
        TaxablePayon2020: Decimal;
    begin

        PayrollHistoricalData.Reset();
        PayrollHistoricalData.SetRange("Employee No", EmpNo);
        PayrollHistoricalData.SetFilter("Period Year", '=%1', 2020);
        PayrollHistoricalData.SetFilter("Period Month", '<=%1', 3);
        PayrollHistoricalData.SetFilter("Taxable Pay", '>%1', 0);
        if PayrollHistoricalData.FindSet then begin
            TaxablePayon2020 := PayrollHistoricalData.Count;
        end;

        exit(TaxablePayon2020);
    end;

    local procedure IanGetDataInLast92020(EmpNo: Code[20]): Decimal
    var
        PayrollHistoricalData: Record "Payroll Historical Data";
        TaxablePayBefore2020: Decimal;
        TaxablePayon2020: Decimal;
    begin
        PayrollHistoricalData.Reset();
        PayrollHistoricalData.SetRange("Employee No", EmpNo);
        PayrollHistoricalData.SetFilter("Period Year", '=%1', 2020);
        PayrollHistoricalData.SetFilter("Period Month", '>%1', 3);
        PayrollHistoricalData.SetFilter("Taxable Pay", '>%1', 0);
        if PayrollHistoricalData.FindSet then begin
            TaxablePayon2020 := PayrollHistoricalData.Count;
        end;

        exit(TaxablePayon2020);
    end;

    local procedure IanGetDataBefore2020(EmpNo: Code[20]): Decimal
    var
        PayrollHistoricalData: Record "Payroll Historical Data";
        TaxablePayBefore2020: Decimal;
        TaxablePayon2020: Decimal;
    begin
        PayrollHistoricalData.Reset();
        PayrollHistoricalData.SetRange("Employee No", EmpNo);
        PayrollHistoricalData.SetFilter("Period Year", '<%1', 2020);
        PayrollHistoricalData.SetFilter("Taxable Pay", '>%1', 0);
        if PayrollHistoricalData.FindSet then begin
            TaxablePayBefore2020 := PayrollHistoricalData.Count;
        end;


        exit(TaxablePayBefore2020);
    end;

    procedure IanIsContractExpiredAndNotRenewed(EmpNo: Code[20]; PayrollPeriod: Date): Boolean
    var
        EmployeeContractDetails: Record "Employee Contract Details";
        PayrollPeriods: Record "Payroll Periods";
        HasExpired: Boolean;
        IsRenewed: Boolean;
        ExpiredContractEndDate: Date;
    begin
        PayrollPeriods.Get(PayrollPeriod);

        HasExpired := false;
        IsRenewed := false;
        EmployeeContractDetails.Reset();
        EmployeeContractDetails.SetRange("Employee No", EmpNo);
        // EmployeeContractDetails.SETCURRENTKEY("Line No");
        // EmployeeContractDetails.SETASCENDING("Line No",TRUE);
        EmployeeContractDetails.SetFilter("Contract End Date", '%1..%2', PayrollPeriods."Start Date", PayrollPeriods."End Date");
        if EmployeeContractDetails.FindFirst() then begin
            HasExpired := true;
            ExpiredContractEndDate := EmployeeContractDetails."Contract End Date";
        end;

        EmployeeContractDetails.Reset();
        EmployeeContractDetails.SetRange("Employee No", EmpNo);
        // EmployeeContractDetails.SETCURRENTKEY("Line No");
        // EmployeeContractDetails.SETASCENDING("Line No",TRUE);
        EmployeeContractDetails.SetFilter("Contract Start Date", '>=%1', ExpiredContractEndDate);
        if EmployeeContractDetails.FindFirst() then
            IsRenewed := true;



        if HasExpired and IsRenewed then
            exit(true)
        else
            exit(false)
    end;

    procedure GetGratuityCode(): Code[20]
    var
    PayrollVitalSetup: Record "Payroll Vital Setup";
    begin
        PayrollVitalSetup.Get;
        PayrollVitalSetup.TestField("Gratuity %");
        if PayrollVitalSetup."Gratuity Code" = '' then
            ERROR('Gratuity Code is not set in Payroll Vital Setup. Please set it up before proceeding.');
        exit(PayrollVitalSetup."Gratuity Code");
    end;

    Procedure GetGratuityPayeCode(): Code[20]
    var
        PayrollVitalSetup: Record "Payroll Vital Setup";
    begin
        PayrollVitalSetup.Get;
        PayrollVitalSetup.TestField("Gratuity %");
        if PayrollVitalSetup."Gratuity PAYE Code" = '' then
            ERROR('Gratuity PAYE Code is not set in Payroll Vital Setup. Please set it up before proceeding.');
        exit(PayrollVitalSetup."Gratuity PAYE Code");
    end;

    Procedure InsertGratuityCodetoEmployeeTransaction(EmpNo: Code[20]; PayrollPeriod: Date; GratuityCode: Code[20]; GratuityAmount: Decimal)
    var
    PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
    begin
        PayrollEmployeeTransaction.Reset();
        PayrollEmployeeTransaction.SetRange("Employee Code", EmpNo);
        PayrollEmployeeTransaction.SetRange("Payroll Period", PayrollPeriod);
        PayrollEmployeeTransaction.SetRange("Transaction Code", GratuityCode);
        if PayrollEmployeeTransaction.FindFirst() then begin
            PayrollEmployeeTransaction."Amount" := GratuityAmount;
            PayrollEmployeeTransaction.Balance := GratuityAmount;
            PayrollEmployeeTransaction.Modify(true);
        end else begin
            PayrollEmployeeTransaction.Init();
            PayrollEmployeeTransaction.Validate("Employee Code",EmpNo);
            PayrollEmployeeTransaction.Validate("Payroll Period",PayrollPeriod);
            PayrollEmployeeTransaction.Validate("Transaction Code",GratuityCode);
            PayrollEmployeeTransaction."Amount" := GratuityAmount;
            PayrollEmployeeTransaction.Balance := GratuityAmount;
            PayrollEmployeeTransaction.Insert(true);
        end;
    end;

    //Calcuate Gratuity Amount for the Employee
    //Check the contract of the employee, check if they were paid halfway in the contract
    //Track the gratuity amount for the employee
    //For attached/seconded employees, calculate the gratuity amount of their current employer
    //Check if contract is long term or short term, short term contracts are not paid halfway
    procedure CalculateCurrentGratuityAmount(EmpNo: Code[20]; PayrollPeriod: Date; BasicPayAmount: Decimal): Decimal
    var
        PayrollVitalSetup: Record "Payroll Vital Setup";
        EmployeeContractDetails: Record "Employee Contract Details";
        PayrollPeriods: Record "Payroll Periods";
        PayrollTransactions: Record "Payroll Period Transaction";
        EmploymentContracts: Record "Employment Contract";
        GratuityPayments: Record "Gratuity Payments";
        Emp: Record Employee;
    begin
        Emp.Get();
        if Emp."Dont Pay Gratuity" then
            exit;
        if Emp."Nature Of Employment" = Emp."Nature Of Employment"::Permanent then
            exit;
        if not IanCheckIfEmployementContractExpires(EmpNo, PayrollPeriod) then
            exit;



        PayrollPeriods.Get(PayrollPeriod);
        EmployeeContractDetails.Reset();
        EmployeeContractDetails.SetRange("Employee No", EmpNo);
        EmployeeContractDetails.SetCurrentKey("Line No");
        EmployeeContractDetails.SetAscending("Line No", true);
        EmployeeContractDetails.SetFilter("Contract End Date", '%1..%2', CalcDate('-1M', PayrollPeriods."Start Date"), PayrollPeriods."End Date");
        EmployeeContractDetails.FindLast;

        EmploymentContracts.Reset();
        EmploymentContracts.SetRange(Code, EmployeeContractDetails."Contract Code");
        EmploymentContracts.FindFirst();
        if not EmploymentContracts.Gratuity then
            exit;





    end;

    Procedure GetMonthlyGratuityAmount(EmpNo: Code[20]; PayrollPeriod: Date; BasicPay: Decimal): Decimal
    var
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        EmployeeContractDetails: Record "Employee Contract Details";
    begin
        EmployeeContractDetails.Reset();
        EmployeeContractDetails.SetRange("Employee No", EmpNo);
        EmployeeContractDetails.SetCurrentKey("Line No");
        EmployeeContractDetails.SetAscending("Line No", true);
        EmployeeContractDetails.SetFilter("Contract Status", '=%1', EmployeeContractDetails."Contract Status"::Active);
        EmployeeContractDetails.SetFilter("Contract End Date", '>=%1', PayrollPeriod);
        if EmployeeContractDetails.FindLast then
            exit(LogGratuityTransaction(EmpNo, EmployeeContractDetails."Line No", EmployeeContractDetails."Contract Start Date", EmployeeContractDetails."Contract End Date", PayrollPeriod, '', BasicPay))
        else
            exit(0);
    end;

    local Procedure LogGratuityTransaction(EmpNo: Code[20]; ContractLineNo: Integer; ContractStartDate: Date; ContractEndDate: Date; PayrollPeriod: Date; GratuityCode: Code[20]; BasicPay: Decimal): Decimal
    var
        GratuityPayments: Record "Gratuity Payments";
        GratuityPaymentsb: Record "Gratuity Payments";
        GratuityAmount: Decimal;
        PayrollVitalSetup: Record "Payroll Vital Setup";
        Emp: Record Employee;
        AttachmentBasicPay: Decimal;
        AttachmentGratuityAmount: Decimal;
    begin
        AttachmentBasicPay := 0;
        AttachmentGratuityAmount := 0;
        GratuityPaymentsb.SetLoadFields("Employee No.", "Payroll Period", "Transaction Code", "Contract No.", "Contract Line No.");
        PayrollVitalSetup.Get;
        PayrollVitalSetup.TestField("Gratuity %");
        GratuityAmount := BasicPay * (PayrollVitalSetup."Gratuity %" / 100);
        Emp.Get(EmpNo);
        if Emp."Dont Pay Gratuity" then
            exit;
        if Emp."Nature Of Employment" = Emp."Nature Of Employment"::Permanent then
            exit;
        //if Emp."Nature Of Employment" = Emp."Nature Of Employment"::Secondary then begin
            AttachmentBasicPay := GetAttachmentBasicPay(EmpNo);
            if AttachmentBasicPay > 0 then
                AttachmentGratuityAmount := (PayrollVitalSetup."Gratuity %" / 100) * AttachmentBasicPay;
        //end;
        GratuityAmount := GratuityAmount - AttachmentGratuityAmount;
        if GratuityAmount <= 0 then
            exit;
        GratuityPaymentsb.Reset();
        GratuityPaymentsb.SetRange("Employee No.", EmpNo);
        GratuityPaymentsb.SetRange("Payroll Period", PayrollPeriod);
        GratuityPaymentsb.SetRange("Transaction Code", GratuityCode);
        GratuityPaymentsb.SetRange("Contract Line No.", ContractLineNo);
        if GratuityPaymentsb.FindFirst() then begin
            GratuityPaymentsb."Basic Pay" := BasicPay;
            GratuityPaymentsb."Gratuity Amount" := GratuityAmount;
            GratuityPaymentsb."Attachment Basic Pay" := AttachmentBasicPay;
            GratuityPaymentsb."Attachment Gratuity Amount" := AttachmentGratuityAmount;
            GratuityPaymentsb.Modify(true);
        end else begin
            GratuityPayments.init();
            GratuityPayments.Validate("Employee No.", EmpNo);
            GratuityPayments.Validate("Payroll Period", PayrollPeriod);
            GratuityPayments.Validate("Transaction Code", GratuityCode);
            GratuityPayments."Basic Pay" := BasicPay;
            GratuityPayments."Attachment Basic Pay" := AttachmentBasicPay;
            GratuityPayments."Gratuity Amount" := GratuityAmount;
            GratuityPayments."Attachment Gratuity Amount" := AttachmentGratuityAmount;
            GratuityPayments."Transaction Code" := GratuityCode;
            GratuityPayments."Payroll Period" := PayrollPeriod;
            GratuityPayments."Contract Line No." := ContractLineNo;
            GratuityPayments."Contract Start Date" := ContractStartDate;
            GratuityPayments."Contract End Date" := ContractEndDate;
            GratuityPayments.Insert();

        end;
        exit(GratuityAmount);
    end;

    procedure GetAttachmentBasicPay(EmpNo: Code[20]): Decimal
    var
        salCard: Record "Payroll Salary Card";
    begin
        salCard.Reset;
        salCard.SetRange(salCard."Employee Code", EmpNo);
        if salCard.Find('-') then begin
            exit(salCard."Attachment Basic Pay");
        end;
    end;

    procedure GetGratuityBalance(EmpNo: Code[20]; PayPeriod: Date): Decimal
    var
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        GratuityAmount: Decimal;
        GratuityPayments: Record "Gratuity Payments";
    begin
        GratuityAmount := 0;
        GratuityPayments.Reset();
        GratuityPayments.SetRange("Employee No.", EmpNo);
        GratuityPayments.SetFilter("Payroll Period", '<=%1', PayPeriod);
        GratuityPayments.SetRange(Paid, false);
        if GratuityPayments.FindSet() then begin
            repeat
                GratuityAmount += GratuityPayments."Gratuity Amount";
            until GratuityPayments.Next = 0;
            exit(GratuityAmount);
        end
        else
            exit(0);
    end;

    Procedure LastGratuityDate(EmpNo: Code[20]): Date
    var
        Emp: Record Employee;
    begin
        Emp.Get(EmpNo);
        if Emp."Last Gratuity Payment Date" <> 0D then
            exit(Emp."Last Gratuity Payment Date");
    end;

    Procedure GetContractHalfwayDate(EmpNo: Code[20]; PayrollPeriod: Date): Date
    var
        EmployeeContractDetails: Record "Employee Contract Details";
        PayrollPeriods: Record "Payroll Periods";
        ContractStartDate: Date;
        ContractEndDate: Date;
        ContractHalfwayDate: Date;
        ContractDuration: DateFormula;
        ContractHalfDuration: DateFormula;
        ContractDays: Integer;
        ContractDaysHalf: Integer;
        ContractDaysDecimal: Decimal;
        ContracthalfString: Text[50];
    begin
        PayrollPeriods.Get(PayrollPeriod);
        EmployeeContractDetails.Reset();
        EmployeeContractDetails.SetRange("Employee No", EmpNo);
        EmployeeContractDetails.SetCurrentKey("Line No");
        EmployeeContractDetails.SetAscending("Line No", true);
        EmployeeContractDetails.SetFilter("Contract End Date", '%1..%2', PayrollPeriods."Start Date", PayrollPeriods."End Date");
        if EmployeeContractDetails.FindLast then begin
            ContractStartDate := EmployeeContractDetails."Contract Start Date";
            ContractEndDate := EmployeeContractDetails."Contract End Date";
            if ContractEndDate < PayrollPeriod then
                exit(0D);
            ContractStartDate := EmployeeContractDetails."Contract Start Date";
            ContractEndDate := EmployeeContractDetails."Contract End Date";
            ContractHalfwayDate := ContractStartDate + ((ContractEndDate - ContractStartDate) / 2);
            exit(ContractHalfwayDate);
        end else
            exit(0D);

    end;
}

