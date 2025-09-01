codeunit 52203476 "Payroll Processing"
{
    // 
    // ++Note
    // Tax on Excess Pension Not Clear /Not indicated anywhere
    // Low Interest Benefits
    // VOQ


    trigger OnRun()
    begin
    end;

    var
        Text020: Label 'Because of circular references, the program cannot calculate a formula.';
        Text012: Label 'You have entered an illegal value or a nonexistent row number.';
        Text013: Label 'You have entered an illegal value or a nonexistent column number.';
        Text017: Label 'The error occurred when the program tried to calculate:\';
        Text018: Label 'Acc. Sched. Line: Row No. = %1, Line No. = %2, Totaling = %3\';
        Text019: Label 'Acc. Sched. Column: Column No. = %4, Line No. = %5, Formula  = %6';
        Text023: Label 'Formulas ending with a percent sign require %2 %1 on a line before it.';
        IansTotalDeduction: Decimal;
        BasicPay: Decimal;
        VitalSetup: Record "Payroll Vital Setup";
        curReliefPersonal: Decimal;
        curReliefInsurance: Decimal;
        curReliefMorgage: Decimal;
        MaxMorgageRelief: Decimal;
        curMaximumRelief: Decimal;
        currMinRelief: Decimal;
        curNssfEmployee: Decimal;
        curNssf_Employer_Factor: Decimal;
        curNHFAmount: Decimal;
        intSHIF_BasedOn: Option Gross,Basic,"Taxable Pay";
        intNHF_BasedOn: Option Gross,Basic,"Taxable Pay";
        NHF_Enabled: Boolean;
        NHFPercentage: Decimal;
        NHF_BaseAmount: Decimal;
        intNSSF_BasedOn: Option Gross,Basic;
        curDisabledLimit: Decimal;
        CheckDisabilityCertificate: Boolean;
        curMaxPensionContrib: Decimal;
        curRateTaxExPension: Decimal;
        curOOIMaxMonthlyContrb: Decimal;
        curOOIDecemberDedc: Decimal;
        curLoanMarketRate: Decimal;
        curLoanCorpRate: Decimal;
        curReliefPension: Decimal;
        curFringeBenefit: Decimal;
        CurMaxFringeBenefit: Decimal;
        FringeInterestRate: Decimal;

        "curshifRel%": Decimal;
        curshifrelenabled: Boolean;
        curNhifRel: Decimal;
        TaxAccount: Code[20];
        salariesAcc: Code[20];
        PayablesAcc: Code[20];
        NSSFEMPyer: Code[20];
        PensionEMPyer: Code[20];
        NSSFEMPyee: Code[20];
        SHIFEMPyer: Code[20];
        SHIFEMPyee: Code[20];
        HREmployee: Record Employee;
        CoopParameters: Option "none",shares,loan,"loan Interest","Emergency loan","Emergency loan Interest","School Fees loan","School Fees loan Interest",Welfare,Pension,NSSF;
        PostingGroup: Record "Employee Posting Group";
        AccSchedMgt: Codeunit AccSchedManagement;
        HREmp2: Record Employee;
        PRTransCode: Record "Payroll Transaction Code";
        HREmployes: Record Employee;
        Cust2: Record Customer;
        curTransSubledger: Option " ",Customer,Vendor;
        curTransSubledgerAccount: Code[20];
        PRSalCard: Record "Payroll Salary Card";
        PRSalCard_2: Record "Payroll Salary Card";
        EmployeeInterestRate: Decimal;
        curMorgageRelief: Decimal;
        PRTransCode_2: Record "Payroll Transaction Code";
        PAYETransaction: Record "Payroll Transaction Code";
        PREmpTrans_2: Record "Payroll Employee Transaction";
        BenifitAmount: Decimal;
        HREmpBankAC: Record "Employee Bank Account";
        Prsalary: Record "Payroll Salary Card";
        ThirdSalary: Decimal;
        CurSalaryRecoveryAmount: Decimal;
        GratuityCalculation: Codeunit "Gratuity Calculation";
        GratuityAccount: Code[20];
        "NHF Account": Code[30];
        PostInGlobal: Option " ",ERP,CBS;
        prVitalSetup: Record "Payroll Vital Setup";
        MaxInsuranceRelief: Decimal;
        P10TransactionType: Enum "P10 Transaction Type";

    [Scope('Onprem')]
    procedure fnInitialize()
    var
        strTableName: Text[50];
        curTransAmount: Decimal;
        curTransBalance: Decimal;
        strTransDescription: Text[50];
        TGroup: Text[30];
        TGroupOrder: Integer;
        TSubGroupOrder: Integer;
        curSalaryArrears: Decimal;
        curPayeArrears: Decimal;
        curGrossPay: Decimal;
        curTotAllowances: Decimal;
        curExcessPension: Decimal;
        curNSSF: Decimal;
        curDefinedContrib: Decimal;
        curPensionStaff: Decimal;
        curNonTaxable: Decimal;
        curGrossTaxable: Decimal;
        curBenefits: Decimal;
        curValueOfQuarters: Decimal;
        curUnusedRelief: Decimal;
        curInsuranceReliefAmount: Decimal;
        curMorgageReliefAmount: Decimal;
        curTaxablePay: Decimal;
        curTaxCharged: Decimal;
        curPAYE: Decimal;
        prPeriodTransactions: Record "Payroll Period Transaction";
        intYear: Integer;
        intMonth: Integer;
        LeapYear: Boolean;
        CountDaysofMonth: Integer;
        DaysWorked: Integer;
        prSalaryArrears: Record "Payroll Salary Card";
        prEmployeeTransactions: Record "Payroll Employee Transaction";
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        prTransactionCodes: Record "Payroll Transaction Code";
        strExtractedFrml: Text[250];
        SpecialTransType: Option Ignore,"Defined Contribution","Home Ownership Savings Plan","Life Insurance","Owner Occupier Interest","Prescribed Benefit","Salary Arrears","Staff Loan","Value of Quarters",Morgage;
        TransactionType: Option Income,Deduction;
        curPensionCompany: Decimal;
        curTaxOnExcessPension: Decimal;
        curNhif_Base_Amount: Decimal;
        curSHIF: Decimal;
        curTotalDeductions: Decimal;
        curNetRnd_Effect: Decimal;
        curNetPay: Decimal;
        curTotCompanyDed: Decimal;
        curOOI: Decimal;
        curHOSP: Decimal;
        curLoanInt: Decimal;
        strTransCode: Text[250];
        fnCalcFringeBenefit: Decimal;
        prEmployerDeductions: Record "Payroll Employer Transaction";
        JournalPostingType: Option " ","G/L Account",Customer,Vendor;
        JournalAcc: Code[20];
        Customer: Record Customer;
        JournalPostAs: Option " ",Debit,Credit;
        "`": Integer;
        PayrollPeriodTransactionCodes: Record "Payroll Transaction Code";
    begin
        VitalSetup.FindFirst;
        curReliefPersonal := VitalSetup."Tax Relief";
        curReliefInsurance := VitalSetup."Insurance Relief";
        curReliefMorgage := VitalSetup."Mortgage Relief";
        curMaximumRelief := VitalSetup."Max Relief";
        curNssfEmployee := VitalSetup."NSSF Employee";
        curNssf_Employer_Factor := VitalSetup."NSSF Employer Factor";
        intSHIF_BasedOn := VitalSetup."SHIF Based on";
        intNHF_BasedOn := VitalSetup."NHF Based On";
        NHF_Enabled := VitalSetup."Activate NHF";
        if NHF_Enabled then
            VitalSetup.TestField("NHF %");
        NHFPercentage := VitalSetup."NHF %";
        MaxMorgageRelief := VitalSetup."Max Mortgage Relief";
        curshifrelenabled := VitalSetup."Enable SHIF Relief";
        "curshifRel%" := VitalSetup."SHIF Relief %";
        curMaxPensionContrib := VitalSetup."Max Pension Contribution";
        curRateTaxExPension := VitalSetup."Tax On Excess Pension";
        curOOIMaxMonthlyContrb := VitalSetup."OOI Deduction";
        curOOIDecemberDedc := VitalSetup."OOI December";
        curLoanMarketRate := VitalSetup."Loan Market Rate";
        curLoanCorpRate := VitalSetup."Loan Corporate Rate";
        currMinRelief := VitalSetup."Minimum Relief Amount";
        curDisabledLimit := VitalSetup."Disbled Tax Limit";
        CheckDisabilityCertificate := VitalSetup."Check Disability Certificate";
        CurSalaryRecoveryAmount := 0;
        MaxInsuranceRelief := VitalSetup."Max Insurance Relief";
    end;

    [Scope('Onprem')]
    procedure fnProcesspayroll(strEmpCode: Code[20]; dtDOE: Date; curBasicPay: Decimal; blnPaysPaye: Boolean; blnPaysNssf: Boolean; blnPaysNhif: Boolean; SelectedPeriod: Date; dtOpenPeriod: Date; Membership: Text[30]; ReferenceNo: Text[30]; dtTermination: Date; blnGetsPAYERelief: Boolean; Dept: Code[20]; blnInsuranceCertificate: Boolean; blnsIsSecondaryEmployee: Boolean; var LessThanAThird: Boolean)
    var
        strTableName: Text[50];
        curTransAmount: Decimal;
        curTransBalance: Decimal;
        strTransDescription: Text[50];
        TGroup: Text[30];
        TGroupOrder: Integer;
        TSubGroupOrder: Integer;
        curSalaryArrears: Decimal;
        curPayeArrears: Decimal;
        curGrossPay: Decimal;
        curTotAllowances: Decimal;
        curExcessPension: Decimal;
        curNSSF: Decimal;
        curDefinedContrib: Decimal;
        curPensionStaff: Decimal;
        curNonTaxable: Decimal;
        curGrossTaxable: Decimal;
        curBenefits: Decimal;
        curValueOfQuarters: Decimal;
        curUnusedRelief: Decimal;
        curInsuranceReliefAmount: Decimal;
        curMorgageReliefAmount: Decimal;
        curTaxablePay: Decimal;
        curTaxCharged: Decimal;
        curPAYE: Decimal;
        prPeriodTransactions: Record "Payroll Period Transaction";
        intYear: Integer;
        intMonth: Integer;
        LeapYear: Boolean;
        CountDaysofMonth: Integer;
        DaysWorked: Integer;
        prSalaryArrears: Record "Payroll Salary Card";
        prEmployeeTransactions: Record "Payroll Employee Transaction";
        prTransactionCodes: Record "Payroll Transaction Code";
        prTransactionCodeB: Record "Payroll Transaction Code";
        strExtractedFrml: Text[250];
        SpecialTransType: Option Ignore,"Defined Contribution","Home Ownership Savings Plan","Life Insurance","Owner Occupier Interest","Prescribed Benefit","Salary Arrears","Staff Loan","Value of Quarters",Mortgage,Pension,"Mortgage Relief";
        curPensionCompany: Decimal;
        curTaxOnExcessPension: Decimal;
        curNhif_Base_Amount: Decimal;
        curSHIF: Decimal;
        curTotalDeductions: Decimal;
        curNetRnd_Effect: Decimal;
        curNetPay: Decimal;
        curTotCompanyDed: Decimal;
        curOOI: Decimal;
        curHOSP: Decimal;
        curLoanInt: Decimal;
        strTransCode: Text[250];
        fnCalcFringeBenefit: Decimal;
        prEmployerDeductions: Record "Payroll Employer Transaction";
        salCard: Record "Payroll Salary Card";
        curBPAYBal: Decimal;
        curPensionReliefAmount: Decimal;
        curIncludeinNet: Decimal;
        JournalPostAs: Option ,Debit,Credit;
        JournalPostingType: Option " ","G/L Account",Customer,Vendor,Credit,Savings;
        JournalAc: Code[20];
        Customer: Record Customer;
        curIncludeGross: Decimal;
        IsCashbenefit: Decimal;
        curNssf_Base_Amount: Decimal;
        PRPeriodTrans: Record "Payroll Period Transaction";
        CurGratuityAMount: Decimal;
        CurGratuityBalance: Decimal;
        NSSFIAmount: Decimal;
        NSSFIIAmount: Decimal;
        HumanResourceSetup: Record "Human Resources Setup";
        NonCashBenefits: Decimal;
        payrollTransactionCodes: Record "Payroll Transaction Code";
        payrollTransactionCodesb: Record "Payroll Transaction Code";
        TransactionType: Enum "Payroll Transaction Type";
        RegularGrossPay: Decimal;
        NonregularPay: Decimal;
        SHIFAmount: Decimal;
        HousingLevyAmount: Decimal;
        GratuityAmount: Decimal;
        GratuityPaye: Decimal;
        GradeAmount: Decimal;
    begin
        if HREmp2.Get(strEmpCode) then
            HREmp2.TestField("Employee Posting Group");
        NonCashBenefits := 0;
        dtOpenPeriod := fnGetOpenPeriod();

        fnInitialize;

        fnGetJournalDet(strEmpCode);

        if SelectedPeriod <> dtOpenPeriod then exit;
        intMonth := Date2DMY(SelectedPeriod, 2);
        intYear := Date2DMY(SelectedPeriod, 3);


        begin

            if (Date2DMY(dtDOE, 2) = Date2DMY(dtOpenPeriod, 2)) and (Date2DMY(dtDOE, 3) = Date2DMY(dtOpenPeriod, 3)) then begin
                CountDaysofMonth := fnDaysInMonth(dtDOE);
                DaysWorked := fnDaysWorked(dtDOE, false);
                curBasicPay := fnBasicPayProrated(strEmpCode, intMonth, intYear, curBasicPay, DaysWorked, CountDaysofMonth)
            end;

            if dtTermination <> 0D then begin
                if (Date2DMY(dtTermination, 2) = Date2DMY(dtOpenPeriod, 2)) and (Date2DMY(dtTermination, 3) = Date2DMY(dtOpenPeriod, 3)) then begin
                    CountDaysofMonth := fnDaysInMonth(dtTermination);
                    DaysWorked := fnDaysWorked(dtTermination, true);
                    curBasicPay := fnBasicPayProrated(strEmpCode, intMonth, intYear, curBasicPay, DaysWorked, CountDaysofMonth)
                end;
            end;

            curBPAYBal := 0;
            salCard.Reset;
            salCard.SetRange(salCard."Employee Code", strEmpCode);
            if salCard.Find('-') then begin
                curBPAYBal := curBasicPay;
            end;


            CurGratuityAMount := 0;
            //CurGratuityAMount := GratuityCalculation.IanCalculateGratuityAmount(strEmpCode, SelectedPeriod, curBasicPay);
            CurGratuityAMount := GratuityCalculation.GetMonthlyGratuityAmount(strEmpCode, SelectedPeriod, curBasicPay);
            CurGratuityBalance := 0;
            strTransDescription := 'Gratuity';
            TGroupOrder := 10;
            TSubGroupOrder := 1;
            CurGratuityBalance := GratuityCalculation.GetGratuityBalance(strEmpCode, SelectedPeriod);
            if CurGratuityBalance > 0 then
                GratuityCalculation.IanCalculateGratuityAmount(strEmpCode, SelectedPeriod);
            curTransAmount := CurGratuityAMount;
            fnUpdatePeriodTrans(strEmpCode, 'GRAT', TGroup, TGroupOrder,
                    TSubGroupOrder, strTransDescription, curTransAmount, CurGratuityBalance,
                    intMonth, intYear, Membership, ReferenceNo, SelectedPeriod, Dept, '', JournalPostAs::Debit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", TransactionType::Income, false, P10TransactionType::"Lump Sum Payment");



            ProcessEmployeeOvertime(strEmpCode, SelectedPeriod);
            curTransAmount := curBasicPay;
            strTransDescription := 'Basic Pay';
            TGroup := 'ALLOWANCE';
            TGroupOrder := 1;
            TSubGroupOrder := 1;
            curBPAYBal := 0;
            fnUpdatePeriodTrans(strEmpCode, 'BPAY', TGroup, TGroupOrder,
                               TSubGroupOrder, strTransDescription, curTransAmount, curBPAYBal,
                               intMonth, intYear, Membership, ReferenceNo, SelectedPeriod, Dept,
                               salariesAcc, JournalPostAs::Debit, JournalPostingType::"G/L Account", ''
                               , CoopParameters::none, true, PostInGlobal::ERP, TransactionType::Income, true, P10TransactionType::Basic);

            //Get Earnings
            GetEarningsPerGrade(strEmpCode, SelectedPeriod);
            RemoveEmployeeAllowancesPerDimension(strEmpCode, SelectedPeriod);
            GetEmployeeAllowancesPerDimension(strEmpCode, SelectedPeriod);
            prEmployeeTransactions.Reset;
            prEmployeeTransactions.SetRange(prEmployeeTransactions."Employee Code", strEmpCode);
            prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Month", intMonth);
            prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Year", intYear);
            prEmployeeTransactions.SetRange("Payroll Period", SelectedPeriod);
            prEmployeeTransactions.SetRange(prEmployeeTransactions.Stopped, false);
            if prEmployeeTransactions.FindSet() then begin
                curTotAllowances := 0;
                NonregularPay := 0;
                repeat
                    prTransactionCodes.Reset;
                    prTransactionCodes.SetRange(prTransactionCodes."Transaction Code", prEmployeeTransactions."Transaction Code");
                    prTransactionCodes.SetRange(prTransactionCodes."Transaction Type", prTransactionCodes."Transaction Type"::Income);
                    if prTransactionCodes.FindFirst() then begin
                        if prTransactionCodes.Blocked then
                            prEmployeeTransactions.Delete()
                        else begin
                            curTransAmount := 0;
                            curTransBalance := 0;
                            strTransDescription := '';
                            strExtractedFrml := '';
                            curIncludeinNet := 0;
                            if prTransactionCodes."Is Formula" then begin
                                strExtractedFrml := fnPureFormula(strEmpCode, intMonth, intYear, prTransactionCodes.Formula);
                                curTransAmount := (fnFormulaResult(strExtractedFrml));
                                curTransAmount := PayrollRounding(curTransAmount);
                                prEmployeeTransactions.Amount := curTransAmount;
                                prEmployeeTransactions.Modify(true);
                            end else begin
                                curTransAmount := prEmployeeTransactions.Amount;
                            end;
                            // GradeAmount := 0;
                            // GradeAmount := GetEmployeeAmountFromGrade(strEmpCode, prTransactionCodes."Transaction Code", SelectedPeriod);
                            // if GradeAmount > 0 then begin
                            //     curTransAmount := GradeAmount;
                            //     curTransAmount := PayrollRounding(curTransAmount);
                            //     prEmployeeTransactions.Amount := curTransAmount;
                            //     prEmployeeTransactions.Modify(true);
                            // end;


                            if prTransactionCodes."Balance Type" = prTransactionCodes."Balance Type"::None then
                                curTransBalance := 0;
                            if prTransactionCodes."Balance Type" = prTransactionCodes."Balance Type"::Increasing then
                                curTransBalance := prEmployeeTransactions.Balance + curTransAmount;
                            if prTransactionCodes."Balance Type" = prTransactionCodes."Balance Type"::Reducing then
                                curTransBalance := prEmployeeTransactions.Balance - curTransAmount;
                            if prTransactionCodes."Include in Net" = true then begin
                                curIncludeinNet := curTransAmount;
                            end;

                            if (Date2DMY(dtDOE, 2) = Date2DMY(dtOpenPeriod, 2)) and (Date2DMY(dtDOE, 3) = Date2DMY(dtOpenPeriod, 3)) then begin
                                CountDaysofMonth := fnDaysInMonth(dtDOE);
                                DaysWorked := fnDaysWorked(dtDOE, false);
                                curTransAmount := fnBasicPayProrated(strEmpCode, intMonth, intYear, curTransAmount, DaysWorked, CountDaysofMonth)
                            end;

                            //Prorate Basic Pay on    {What if someone leaves within the same month they are employed}
                            if dtTermination <> 0D then begin
                                if (Date2DMY(dtTermination, 2) = Date2DMY(dtOpenPeriod, 2)) and (Date2DMY(dtTermination, 3) = Date2DMY(dtOpenPeriod, 3)) then begin
                                    CountDaysofMonth := fnDaysInMonth(dtTermination);
                                    DaysWorked := fnDaysWorked(dtTermination, true);
                                    curTransAmount := fnBasicPayProrated(strEmpCode, intMonth, intYear, curTransAmount, DaysWorked, CountDaysofMonth)
                                end;
                            end;
                            // Prorate Allowances Here
                            if prEmployeeTransactions."Temporary Transaction" then begin
                                if prEmployeeTransactions."Start Date" <> 0D then begin
                                    prEmployeeTransactions.TestField("End Date");
                                    curTransAmount := ProratePay(prEmployeeTransactions."Payroll Period", curTransAmount, prEmployeeTransactions."Start Date", prEmployeeTransactions."End Date");
                                end;

                            end;


                            //Add Non Taxable Here
                            if (not prTransactionCodes.Taxable) and (prTransactionCodes."Special Transactions" =
                            prTransactionCodes."Special Transactions"::None) then
                                curNonTaxable := curNonTaxable + curTransAmount;

                            //Added to ensure special transaction that are not taxable are not inlcuded in list of Allowances
                            if (not prTransactionCodes.Taxable) and (prTransactionCodes."Special Transactions" <>
                            prTransactionCodes."Special Transactions"::Gratuity) then
                                curTransAmount := 0;

                            curTotAllowances := curTotAllowances + curTransAmount;
                            curTransAmount := curTransAmount;
                            curTransBalance := curTransBalance;
                            strTransDescription := prTransactionCodes."Transaction Name";
                            if prTransactionCodes."Non-Regular Pay" then
                                NonregularPay := NonregularPay + curTransAmount;
                            IF prTransactionCodes."Non-Cash Benefit" THEN BEGIN
                                NonCashBenefits := NonCashBenefits + curTransAmount;
                            END;

                            TGroup := 'ALLOWANCE';
                            TGroupOrder := 3;
                            TSubGroupOrder := 0;

                            JournalPostingType := JournalPostingType::" ";
                            JournalAc := '';
                            if prTransactionCodes.Subledger <> prTransactionCodes.Subledger::" " then begin


                                if prTransactionCodes.Subledger = prTransactionCodes.Subledger::Customer then begin

                                    Customer.Reset;
                                    Customer.SetRange(Customer."No.", strEmpCode);
                                    if Customer.Find('-') then begin
                                        JournalAc := strEmpCode;
                                        JournalPostingType := JournalPostingType::Customer;
                                    end;
                                end;

                                if prTransactionCodes.Subledger = prTransactionCodes.Subledger::Vendor then begin
                                    HREmployes.Reset;
                                    HREmployes.SetRange(HREmployes."No.", strEmpCode);
                                    if HREmployes.Find('-') then begin
                                        JournalAc := prEmployeeTransactions."Subledger Account";
                                        JournalPostingType := JournalPostingType::Vendor;
                                    end;
                                end;

                            end else begin

                                JournalPostingType := JournalPostingType::"G/L Account";
                                JournalAc := prTransactionCodes."GL Account";

                            end;
                            fnUpdatePeriodTrans(strEmpCode, prTransactionCodes."Transaction Code", TGroup, TGroupOrder, TSubGroupOrder,
                            strTransDescription, curTransAmount, curTransBalance, intMonth, intYear, prEmployeeTransactions.Membership,
                            prEmployeeTransactions."Reference No", SelectedPeriod, Dept, JournalAc, JournalPostAs::Debit, JournalPostingType, '',
                            prTransactionCodes."coop parameters", false, PostInGlobal::ERP, TransactionType::Income, prTransactionCodes."Show on Payroll Summary", prTransactionCodes."P10 Transaction Type");
                        end;
                    end;
                until prEmployeeTransactions.Next = 0;
            end;
            if IsIncrementMonth(SelectedPeriod, strEmpCode) then
                EffectNewEmploymentTerms(SelectedPeriod, strEmpCode);
            curBasicPay := GetBasicPay(strEmpCode, SelectedPeriod);
            curTotalDeductions := GetTotalAllowances(strEmpCode, SelectedPeriod);
            curGrossPay := (curBasicPay + curTotAllowances + curSalaryArrears + curIncludeGross) - (CurSalaryRecoveryAmount + NonCashBenefits);
            curTransAmount := PayrollRounding(curGrossPay);
            RegularGrossPay := curTransAmount - NonregularPay;
            strTransDescription := 'Gross Pay';
            TGroup := 'GROSS PAY';
            TGroupOrder := 4;
            TSubGroupOrder := 1;
            fnUpdatePeriodTrans(strEmpCode, 'GPAY', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription, curTransAmount, 0, intMonth,
             intYear, '', '', SelectedPeriod, Dept, '', JournalPostAs::Debit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", TransactionType::Income, true, P10TransactionType::"Gross Pay");

            curTransAmount := PayrollRounding(RegularGrossPay);
            strTransDescription := 'Regular Pay';
            TGroup := 'GROSS PAY';
            TGroupOrder := 4;
            TSubGroupOrder := 0;
            fnUpdatePeriodTrans(strEmpCode, 'REGPAY', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription, curTransAmount, 0, intMonth,
             intYear, '', '', SelectedPeriod, Dept, '', JournalPostAs::Debit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", TransactionType::Income, false, P10TransactionType::" ");
            ProcessStatutoryDeductions(SelectedPeriod, strEmpCode);
            // NSSFIAmount := 0;
            // prVitalSetup.Get();
            // prVitalSetup.TestField("NSSF Tier I Code");
            // prVitalSetup.TestField("NSSF Tier II Code");
            // NSSFIAmount := GetBracketNSSFI(prVitalSetup."NSSF Tier I Code", curGrossPay);
            // NSSFIAmount := Round(NSSFIAmount,1,'>');
            // curTransAmount := NSSFIAmount;
            // strTransDescription := 'N.S.S.F TIER I';
            // TGroup := 'STATUTORIES';
            // TGroupOrder := 7;
            // TSubGroupOrder := 1;
            // fnUpdatePeriodTrans(strEmpCode, 'NSSF TIER I', TGroup, TGroupOrder, TSubGroupOrder,
            // strTransDescription, curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
            // NSSFEMPyee, JournalPostAs::Credit, JournalPostingType::"G/L Account", '', CoopParameters::NSSF, true, PostInGlobal::ERP, TransactionType::Deduction, true);


            // NSSFIIAmount := 0;
            // NSSFIIAmount := GetBracketNSSFII(prVitalSetup."NSSF Tier II Code", curGrossPay);
            // NSSFIIAmount := Round(NSSFIIAmount,1,'>');
            // curTransAmount := NSSFIIAmount;
            // strTransDescription := 'N.S.S.F TIER II';
            // TGroup := 'STATUTORIES';
            // TGroupOrder := 7;
            // TSubGroupOrder := 1;
            // fnUpdatePeriodTrans(strEmpCode, 'NSSF TIER II', TGroup, TGroupOrder, TSubGroupOrder,
            // strTransDescription, curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
            // NSSFEMPyee, JournalPostAs::Credit, JournalPostingType::"G/L Account", '', CoopParameters::NSSF, true, PostInGlobal::ERP, TransactionType::Deduction, true);
            // curNSSF := NSSFIAmount + NSSFIIAmount;
            //Update Employer nssf
            // curTransAmount := NSSFIAmount;
            // fnUpdateEmployerDeductions(strEmpCode, 'NSSF TIER I',
            //          'EMP', TGroupOrder, TSubGroupOrder, '', curTransAmount, 0, intMonth, intYear,
            //           '', '', SelectedPeriod, NSSFEMPyer, NSSFEMPyee, true);
            // curTransAmount := NSSFIIAmount;
            // fnUpdateEmployerDeductions(strEmpCode, 'NSSF TIER II',
            //          'EMP', TGroupOrder, TSubGroupOrder, '', curTransAmount, 0, intMonth, intYear,
            //           '', '', SelectedPeriod, NSSFEMPyer, NSSFEMPyee, true);


            curTransAmount := 0;
            //Get the N.H.I.F amount for the month GBT
            curNhif_Base_Amount := 0;
            curNhif_Base_Amount := RegularGrossPay;
            if blnPaysNhif then begin
                // curSHIF := fnGetEmployeeSHIF(curNhif_Base_Amount);
                // curSHIF := Round(curSHIF,1,'>');
                // if CurSHIF < 300 then
                // curSHIF :=300;
                // curTransAmount :=Round(curSHIF,1,'>');
                // SHIFAmount := curTransAmount;
                // strTransDescription := 'S.H.I.F';
                // TGroup := 'STATUTORIES';
                // TGroupOrder := 7;
                // TSubGroupOrder := 2;
                // fnUpdatePeriodTrans(strEmpCode, 'SHIF', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                //  curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                //  SHIFEMPyee, JournalPostAs::Credit, JournalPostingType::"G/L Account", '', CoopParameters::none, true, PostInGlobal::ERP, TransactionType::Deduction, true);
                // curNhifRel := 0;
            end;
            //National Housing fund
            // NHF_BaseAmount := 0;
            // NHF_BaseAmount := RegularGrossPay;
            // //if NHF_Enabled then begin
            //     curNHFAmount := NHFPercentage / 100 * NHF_BaseAmount;
            //     curNHFAmount := Round(curNHFAmount,1,'>');
            //     curTransAmount := Round(curNHFAmount,1,'>');
            //     HousingLevyAmount := curTransAmount;
            //     strTransDescription := 'Housing Levy';
            // TGroup := 'STATUTORIES';
            // TGroupOrder := 7;
            // TSubGroupOrder := 2;
            // fnUpdatePeriodTrans(strEmpCode, 'NHF', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
            //  curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
            //  "NHF Account", JournalPostAs::Credit, JournalPostingType::"G/L Account", '', CoopParameters::none, true, PostInGlobal::ERP, TransactionType::Deduction, true);
            // fnUpdateEmployerDeductions(strEmpCode, 'NHF',
            //      'EMP', TGroupOrder, TSubGroupOrder, '', curTransAmount, 0, intMonth, intYear,
            //       '', '', SelectedPeriod, NSSFEMPyer, NSSFEMPyee,true);
            // end;
            //National housing fund
            //************************************************************************************************************************************
            //**********************************NITA*****************************************/
            // curTransAmount := 0;
            // curTransAmount := 50;
            // fnUpdateEmployerDeductions(strEmpCode, 'Training Levy',
            //          'EMP', TGroupOrder, TSubGroupOrder, '', curTransAmount, 0, intMonth, intYear,
            //           '', '', SelectedPeriod, NSSFEMPyer, NSSFEMPyee, true);
            //**********************************NITA*****************************************/

            //Get the Defined contribution to post based on the Max Def contrb allowed   ****************All Defined Contributions not included
            curDefinedContrib := curNSSF; //(curNSSF + curPensionStaff + curNonTaxable) - curMorgageReliefAmount
            curTransAmount := curDefinedContrib;
            //error('%1',curTransAmount);
            strTransDescription := 'Contribution Benefit';
            TGroup := 'TAX CALCULATIONS';
            TGroupOrder := 6;
            TSubGroupOrder := 1;
            fnUpdatePeriodTrans(strEmpCode, 'DEFCON', TGroup, TGroupOrder, TSubGroupOrder,
             strTransDescription, curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
             '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", TransactionType::Deduction, false, P10TransactionType::"Pension Contribution");

            strTransDescription := 'SHIF Contributions';
            curTransAmount := SHIFAmount;
            TGroup := 'TAX CALCULATIONS';
            TGroupOrder := 6;
            TSubGroupOrder := 1;
            // fnUpdatePeriodTrans(strEmpCode, 'SHIFCON', TGroup, TGroupOrder, TSubGroupOrder,
            //  strTransDescription, curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
            //  '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", TransactionType::Deduction, false);
            // strTransDescription := 'HL Contributions';
            // curTransAmount := HousingLevyAmount;
            // TGroup := 'TAX CALCULATIONS';
            // TGroupOrder := 6;
            // TSubGroupOrder := 1;
            // fnUpdatePeriodTrans(strEmpCode, 'NHFCON', TGroup, TGroupOrder, TSubGroupOrder,
            //  strTransDescription, curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
            //  '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", TransactionType::Deduction, false);
            //Get the Gross taxable amount
            //>GrossTaxable = Gross + Benefits + nValueofQuarters  ******Confirm CurValueofQuaters
            curGrossTaxable := curGrossPay + curBenefits + curValueOfQuarters;

            //>If GrossTaxable = 0 Then TheDefinedToPost = 0
            if curGrossTaxable = 0 then curDefinedContrib := 0;



            //Added for auto relief calculation
            if ((curGrossPay - curNSSF) <= currMinRelief) then begin
                blnGetsPAYERelief := false;
            end else begin
                blnGetsPAYERelief := true;
                //If employee is marked on salary card as not entitle to personal relief
                PRSalCard_2.Reset;
                if PRSalCard_2.Get(strEmpCode) then begin
                    if PRSalCard_2."Stop Relief" then blnGetsPAYERelief := false;
                end;

            end;



            //+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
            //>Pension Contribution [self] relief
            curPensionStaff := fnGetSpecialTransAmount(strEmpCode, intMonth, intYear,
            SpecialTransType::"Defined Contribution", false);//Self contrib Pension is 1 on [Special Transaction]
            if curPensionStaff > 0 then begin
                if curPensionStaff > curMaxPensionContrib then
                    curTransAmount := PayrollRounding(curMaxPensionContrib)
                else
                    curTransAmount := PayrollRounding(curPensionStaff);

                // strTransDescription := 'Pension Relief';
                strTransDescription := 'Defined Contribution';
                TGroup := 'TAX CALCULATIONS';
                TGroupOrder := 6;
                TSubGroupOrder := 2;
                fnUpdatePeriodTrans(strEmpCode, 'PNSR', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", TransactionType::Income, false, P10TransactionType::" ")
            end;
            curMorgageRelief := fnGetSpecialTransAmount(strEmpCode, intMonth, intYear,
               SpecialTransType::Mortgage, false);
            if curMorgageRelief > MaxMorgageRelief then
                curMorgageRelief := MaxMorgageRelief;
            if curMorgageRelief > 0 then begin
                curTransAmount := curMorgageRelief;
                strTransDescription := 'Mortgage Relief';
                TGroup := 'TAX CALCULATIONS';
                TGroupOrder := 6;
                TSubGroupOrder := 9;
                fnUpdatePeriodTrans(strEmpCode, 'MORG-RL', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", TransactionType::Income, false, P10TransactionType::"Mortgage Interest");
            end;


            //if he PAYS paye only*******************I
            if blnPaysPaye and blnGetsPAYERelief then begin
                //Get Insurance Relief
                curInsuranceReliefAmount := fnGetSpecialTransAmount(strEmpCode, intMonth, intYear,
                    SpecialTransType::"Life Insurance", false); //Insurance is 3 on [Special Transaction]
                if curInsuranceReliefAmount > MaxInsuranceRelief then
                    curInsuranceReliefAmount := MaxInsuranceRelief;
                //********************************************************************************************************************************************************
                //Added DW - for employees who have brought the Insurance certificate, they are entitled to Insurance relief, Otherwise NO
                //Place a check mark on the Salary Card to YES
                if (curInsuranceReliefAmount > 0) then begin //AND (blnInsuranceCertificate)THEN BEGIN
                    curTransAmount := Round(curInsuranceReliefAmount, 1, '<');
                    strTransDescription := 'Insurance Relief';
                    TGroup := 'TAX CALCULATIONS';
                    TGroupOrder := 6;
                    TSubGroupOrder := 8;
                    fnUpdatePeriodTrans(strEmpCode, 'INSR', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                    curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                    '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", TransactionType::Income, false, P10TransactionType::"Insurance Relief");
                end;
                //********************************************************************************************************************************************************
                //Get Pension Relief
                curPensionReliefAmount := fnGetSpecialTransAmount(strEmpCode, intMonth, intYear,
                SpecialTransType::Pension, false); //Insurance is 3 on [Special Transaction]
                if curPensionReliefAmount > 0 then begin
                    curTransAmount := curPensionReliefAmount;
                    strTransDescription := 'Insurance Pension Relief';
                    TGroup := 'TAX CALCULATIONS';
                    TGroupOrder := 6;
                    TSubGroupOrder := 8;
                    fnUpdatePeriodTrans(strEmpCode, 'IPR', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                    curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                    '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", TransactionType::Income, false, P10TransactionType::"Insurance Relief");

                end;

                //>OOI
                curOOI := fnGetSpecialTransAmount(strEmpCode, intMonth, intYear,
                SpecialTransType::"Owner Occupier Interest", false); //Morgage is LAST on [Special Transaction]
                if curOOI > 0 then begin
                    if curOOI <= curOOIMaxMonthlyContrb then
                        curTransAmount := curOOI
                    else
                        curTransAmount := curOOIMaxMonthlyContrb;

                    curOOI := curTransAmount;

                    strTransDescription := 'Owner Occupier Interest';
                    TGroup := 'TAX CALCULATIONS';
                    TGroupOrder := 6;
                    TSubGroupOrder := 3;
                    fnUpdatePeriodTrans(strEmpCode, 'OOI', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                    curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                    '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::ERP, TransactionType::Income, false, P10TransactionType::"Owner Occupier");
                end;

                //HOSP
                curHOSP := fnGetSpecialTransAmount(strEmpCode, intMonth, intYear,
                SpecialTransType::"Home Ownership Savings Plan", false); //Home Ownership Savings Plan
                if curHOSP > 0 then begin
                    if curHOSP <= curReliefMorgage then
                        curTransAmount := curHOSP
                    else
                        curTransAmount := curReliefMorgage;

                    strTransDescription := 'Home Ownership Savings Plan';
                    TGroup := 'TAX CALCULATIONS';
                    TGroupOrder := 6;
                    TSubGroupOrder := 4;
                    fnUpdatePeriodTrans(strEmpCode, 'HOSP', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                    curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                    '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::ERP, TransactionType::Deduction, true, P10TransactionType::"Home Ownership");
                end;

                //Dann
                //Mortage Relief



                //Fringe Benefits and Low interest Benefits

            end;

            BenifitAmount := 0;

            PRTransCode_2.Reset;
            PRTransCode_2.SetRange(PRTransCode_2."Transaction Type", PRTransCode_2."Transaction Type"::"Company Deduction");
            if PRTransCode_2.Find('-') then begin
                PREmpTrans_2.Reset;
                PREmpTrans_2.SetRange(PREmpTrans_2."Transaction Code", PRTransCode_2."Transaction Code");
                PREmpTrans_2.SetRange(PREmpTrans_2."Employee Code", strEmpCode);
                PREmpTrans_2.SetRange(PREmpTrans_2."Payroll Period", SelectedPeriod);
                if PREmpTrans_2.Find('-') then begin
                    if PRTransCode_2.Taxable then BenifitAmount := PREmpTrans_2.Amount;
                end;
            end;
            //Insert in to PR Period Trans
            strTransDescription := PRTransCode_2."Transaction Name";
            curTransAmount := PREmpTrans_2.Amount;
            TGroup := 'TAX CALCULATIONS';
            TGroupOrder := 6;
            TSubGroupOrder := 1;
            /*
            fnUpdatePeriodTrans(strEmpCode, PRTransCode_2."Transaction Code", TGroup, TGroupOrder, TSubGroupOrder,
             strTransDescription, curTransAmount, 0, intMonth, intYear,'','',SelectedPeriod,Dept,
             '',JournalPostAs::Credit,JournalPostingType::" ",'',CoopParameters::none,FALSE);
             */
            //Initialize
            curTransAmount := 0;
            curTransBalance := 0;
            strTransDescription := '';
            //Added Dann for KEPHIS
            curFringeBenefit := 0;
            fnCalcFringeBenefit := 0;
            prEmployeeTransactions.Reset;
            prEmployeeTransactions.SetRange("Employee Code", strEmpCode);
            prEmployeeTransactions.SetRange("Payroll Period", SelectedPeriod);
            if prEmployeeTransactions.FindSet then begin
                repeat
                    if (prTransactionCodes.Get(prEmployeeTransactions."Transaction Code")) and (prTransactionCodes."Fringe Benefit") then begin
                        if prTransactionCodes."Interest Rate" < curLoanMarketRate then begin
                            FringeInterestRate := 0;
                            FringeInterestRate := curLoanMarketRate - prTransactionCodes."Interest Rate";
                            fnCalcFringeBenefit := (FringeInterestRate / 100) * prEmployeeTransactions.Balance;
                            fnCalcFringeBenefit := fnCalcFringeBenefit / 12;
                            fnCalcFringeBenefit := (30 / 100) * fnCalcFringeBenefit;
                            // ((curLoanMarketRate - prTransactionCodes."Interest Rate")* prEmployeeTransactions.Balance)/12;
                            // curFringeBenefit := (30/100) * fnCalcFringeBenefit;
                            curFringeBenefit := curFringeBenefit + fnCalcFringeBenefit;
                            IF curFringeBenefit > 30000 then
                                curFringeBenefit := 30000;
                        end;
                    end
                until prEmployeeTransactions.Next = 0;
            end;
            if curFringeBenefit <> 0 then begin
                curTransAmount := curFringeBenefit;
                strTransDescription := 'Fringe Benefit';
                TGroup := 'TAX CALCULATIONS';
                TGroupOrder := 6;
                TSubGroupOrder := 2;
                fnUpdatePeriodTrans(strEmpCode, 'FRBEN', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", TransactionType::"Company Deduction", false, P10TransactionType::"Fringe Benefit");

            end;

            if not blnsIsSecondaryEmployee then begin
                if curPensionStaff > curMaxPensionContrib then
                    curPensionStaff := curMaxPensionContrib;
                //     curTaxablePay := (curGrossTaxable + NonCashBenefits) - (curSalaryArrears + curDefinedContrib + curMaxPensionContrib + curOOI + curHOSP + curNonTaxable
                //                      + curPensionReliefAmount + SHIFAmount + HousingLevyAmount) + BenifitAmount + curMorgageRelief
                // else
                //     curTaxablePay := (curGrossTaxable + NonCashBenefits) - (curSalaryArrears + curDefinedContrib + curPensionStaff + curOOI + curHOSP + curNonTaxable

                //                    + curPensionReliefAmount + SHIFAmount + HousingLevyAmount) + BenifitAmount + curMorgageRelief;//GR
                curTaxablePay := GetTaxablePay(SelectedPeriod, strEmpCode) - (curPensionStaff + curMorgageRelief);
            end else
                curTaxablePay := GetTaxablePay(SelectedPeriod, strEmpCode) - (curPensionStaff + curMorgageRelief);
            // curTaxablePay := curGrossPay + NonCashBenefits-curMorgageRelief;


            curTaxablePay := PayrollRounding(curTaxablePay);
            HREmp2.Reset;
            if HREmp2.Get(strEmpCode) then begin
                if HREmp2.Disabled = true then begin
                    if CheckDisabilityCertificate and (HREmp2."Exemption Cert Expiry Date" < SelectedPeriod) then
                        curDisabledLimit := 0;
                    curTaxablePay := curTaxablePay - curDisabledLimit;
                    curTransAmount := curDisabledLimit;

                    strTransDescription := 'Precalc. PAYE';
                    TGroup := 'TAX CALCULATIONS';
                    TGroupOrder := 6;
                    TSubGroupOrder := 5;
                    fnUpdatePeriodTrans(strEmpCode, 'PRECALC', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                    curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                    '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::ERP, TransactionType::Deduction, false, P10TransactionType::"Precalc Paye");
                end;
            end;
            curTaxablePay := PayrollRounding(curTaxablePay);
            curTransAmount := curTaxablePay;
            strTransDescription := 'Taxable Pay';
            TGroup := 'TAX CALCULATIONS';
            TGroupOrder := 6;
            TSubGroupOrder := 6;
            fnUpdatePeriodTrans(strEmpCode, 'TXBP', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
            curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
            '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", TransactionType::Deduction, true, P10TransactionType::"Taxable Pay");




            //Get the Tax charged for the month
            //Added for auto relief calculation
            if (curGrossPay - curNSSF) <= currMinRelief then begin
                blnPaysPaye := false;
            end else begin
                blnPaysPaye := true;
            end;
            if blnPaysPaye then begin
                //Added:: Dann.... Special tax for disabled employee
                HREmp2.Reset;
                if HREmp2.Get(strEmpCode) then begin
                    if HREmp2.Disabled = true then begin
                        //  blnPaysPaye:=FALSE;
                        //gr
                        if blnsIsSecondaryEmployee then
                            curTaxCharged := fnGetEmployeePaye(curTaxablePay, true)
                        else
                            curTaxCharged := fnGetEmployeePaye(curTaxablePay, false);
                        curTaxCharged := PayrollRounding(curTaxCharged);
                        if curTaxCharged < 0 then
                            curTaxCharged := 0;
                        curTransAmount := curTaxCharged;
                        strTransDescription := 'Tax Charged';
                        TGroup := 'TAX CALCULATIONS';
                        TGroupOrder := 6;
                        TSubGroupOrder := 7;
                        fnUpdatePeriodTrans(strEmpCode, 'TXCHRG', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                        curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                        '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", TransactionType::Deduction, true, P10TransactionType::"Tax Charged");
                        //-end Gr
                    end else begin
                        if blnsIsSecondaryEmployee then
                            curTaxCharged := fnGetEmployeePaye(curTaxablePay, true)
                        else
                            curTaxCharged := fnGetEmployeePaye(curTaxablePay, false);
                        curTransAmount := curTaxCharged;
                        strTransDescription := 'Tax Charged';
                        TGroup := 'TAX CALCULATIONS';
                        TGroupOrder := 6;
                        TSubGroupOrder := 7;
                        fnUpdatePeriodTrans(strEmpCode, 'TXCHRG', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                        curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                        '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", TransactionType::Deduction, true, P10TransactionType::"Tax Charged");
                        //MESSAGE(FORMAT('herere'));
                    end;
                end;
            end;


            if blnsIsSecondaryEmployee then
                blnGetsPAYERelief := false;

            if blnGetsPAYERelief and (curTaxCharged > 0) then begin
                curReliefPersonal := curReliefPersonal + curUnusedRelief; //*****Get curUnusedRelief
                curTransAmount := curReliefPersonal;
                strTransDescription := 'Personal Relief';
                TGroup := 'TAX CALCULATIONS';
                TGroupOrder := 6;
                TSubGroupOrder := 9;
                fnUpdatePeriodTrans(strEmpCode, 'PSNR', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                 curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                 '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", TransactionType::Income, false, P10TransactionType::"Personal Relief");
            end
            else
                curReliefPersonal := 0;



            //Get the Net PAYE amount to post for the month
            curTaxCharged := PayrollRounding(curTaxCharged);
            if blnsIsSecondaryEmployee then
                curPAYE := curTaxCharged else begin
                if (curReliefPersonal + curInsuranceReliefAmount + curNhifRel) > curMaximumRelief then begin
                    curPAYE := curTaxCharged - curMaximumRelief - curReliefPersonal - curNhifRel;//hosea
                end else begin
                    //******************************************************************************************************************************************
                    //Added DW: Only for Employees who have brought their insurance Certificate are entitled to Insurance Relief Otherwise NO
                    //Place a check mark on the Salary Card to YES
                    if (blnInsuranceCertificate) then begin
                        curPAYE := curTaxCharged - (curReliefPersonal + curInsuranceReliefAmount + curNhifRel);
                    end else begin
                        curPAYE := curTaxCharged - (curReliefPersonal + curNhifRel);
                    end;
                    //******************************************************************************************************************************************
                end;
            end;

            //Added for auto PAYE calculation
            if (curGrossPay - curNSSF) <= currMinRelief then begin
                blnPaysPaye := false;
            end else begin
                blnPaysPaye := true;
            end;

            //P.A.Y.for Board members
            HREmployee.Reset;
            HREmployee.SetRange(HREmployee."No.", strEmpCode);
            HREmployee.SetRange(HREmployee."Nature Of Employment", HREmployee."Nature Of Employment"::Board);
            if HREmployee.Find('-') then
                curPAYE := curBasicPay * 0.3
            else
                // MESSAGE(FORMAT(curBasicPay));
                curPAYE := PayrollRounding(curPAYE);
            if not blnPaysPaye then curPAYE := 0; //Get statutory Exemption for the staff. If exempted from tax, set PAYE=0
            curTransAmount := curPAYE;
            PAYETransaction.Reset();
            PAYETransaction.SetRange(PAYE, true);
            PAYETransaction.findfirst();
            if curPAYE < 0 then curTransAmount := 0;
            strTransDescription := PAYETransaction."Transaction Name";
            TGroup := 'DEDUCTION';
            TGroupOrder := 8;
            TSubGroupOrder := 0;
            fnUpdatePeriodTrans(strEmpCode, PAYETransaction."Transaction Code", TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
             curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
             TaxAccount, JournalPostAs::Credit, JournalPostingType::"G/L Account", '', CoopParameters::none, true, PostInGlobal::ERP, TransactionType::Deduction, true, P10TransactionType::"PAYE");
        end;

        //Calculate company deductions
        prEmployeeTransactions.Reset;
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Employee Code", strEmpCode);
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Month", intMonth);
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Year", intYear);
        prEmployeeTransactions.SetRange(prEmployeeTransactions.Stopped, false);
        if prEmployeeTransactions.Find('-') then begin
            curTotalDeductions := 0;
            repeat
                prTransactionCodes.Reset;
                prTransactionCodes.SetRange(prTransactionCodes."Transaction Code", prEmployeeTransactions."Transaction Code");
                prTransactionCodes.SetRange(prTransactionCodes."Transaction Type", prTransactionCodes."Transaction Type"::"Company Deduction");
                if prTransactionCodes.Find('-') then begin
                    if prTransactionCodes.Blocked then
                        prEmployeeTransactions.Delete()
                    else begin
                        curTransAmount := 0;
                        curTransBalance := 0;
                        strTransDescription := '';
                        strExtractedFrml := '';
                        strTransDescription := prTransactionCodes."Transaction Name";
                        JournalAc := prTransactionCodes."GL Account";
                        if prTransactionCodes."Is Formula" then begin
                            strExtractedFrml := fnPureFormula(strEmpCode, intMonth, intYear, prTransactionCodes.Formula);
                            curTransAmount := fnFormulaResult(strExtractedFrml); //Get the calculated amount
                            prEmployeeTransactions.Amount := curTransAmount;
                            prEmployeeTransactions.Modify(true);
                        end else begin
                            curTransAmount := prEmployeeTransactions.Amount;
                        end;

                        if prTransactionCodes."Balance Type" = prTransactionCodes."Balance Type"::None then
                            curTransBalance := 0;
                        if prTransactionCodes."Balance Type" = prTransactionCodes."Balance Type"::Increasing then
                            curTransBalance := prEmployeeTransactions.Balance + curTransAmount;
                        if prTransactionCodes."Balance Type" = prTransactionCodes."Balance Type"::Reducing then
                            curTransBalance := prEmployeeTransactions.Balance - curTransAmount;

                        TGroup := 'EMPLOYER';
                        TGroupOrder := 8;
                        TSubGroupOrder := 0;
                        prTransactionCodeB.Get(prEmployeeTransactions."Transaction Code");
                        fnUpdatePeriodTrans(strEmpCode, prEmployeeTransactions."Transaction Code", TGroup, TGroupOrder, TSubGroupOrder,
                         strTransDescription, curTransAmount, curTransBalance, intMonth,
                         intYear, prEmployeeTransactions.Membership, prEmployeeTransactions."Reference No", SelectedPeriod, Dept,
                         JournalAc, JournalPostAs::Credit, JournalPostingType, prEmployeeTransactions."Loan Number",
                         prTransactionCodes."coop parameters", true, PostInGlobal::ERP, TransactionType::"Company Deduction", prTransactionCodeB."Show on Payroll Summary", prTransactionCodeB."P10 Transaction Type");
                    end;
                end;
            until prEmployeeTransactions.Next = 0;
        end;
        //Calculate Company Deductions Korir

        prEmployeeTransactions.Reset;
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Employee Code", strEmpCode);
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Month", intMonth);
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Year", intYear);
        prEmployeeTransactions.SetRange("Payroll Period", SelectedPeriod);
        prEmployeeTransactions.SetRange(prEmployeeTransactions.Stopped, false);
        if prEmployeeTransactions.FindSet() then begin
            curTotalDeductions := 0;
            repeat
                prTransactionCodes.Reset;
                prTransactionCodes.SetRange(prTransactionCodes."Transaction Code", prEmployeeTransactions."Transaction Code");
                prTransactionCodes.SetRange(prTransactionCodes."Transaction Type", prTransactionCodes."Transaction Type"::Deduction);
                if prTransactionCodes.Find('-') then begin
                    if prTransactionCodes.Blocked then
                        prEmployeeTransactions.Delete()
                    else begin
                        curTransAmount := 0;
                        curTransBalance := 0;
                        strTransDescription := '';
                        strExtractedFrml := '';

                        if prTransactionCodes."Is Formula" then begin
                            strExtractedFrml := fnPureFormula(strEmpCode, intMonth, intYear, prTransactionCodes.Formula);
                            curTransAmount := fnFormulaResult(strExtractedFrml); //Get the calculated amount
                            prEmployeeTransactions.Amount := curTransAmount;
                            prEmployeeTransactions.Modify(true);
                        end else begin
                            curTransAmount := prEmployeeTransactions.Amount;
                        end;
                        //**************************If "deduct Premium" is not ticked and the type is mortgage- Dennis*****
                        if (prTransactionCodes."Special Transactions" = prTransactionCodes."Special Transactions"::Mortgage) then begin
                            curTransAmount := 0;
                        end;
                        //**************************If "deduct Premium" is not ticked and the type is mortgage- Dennis*****
                        if (prTransactionCodes."Special Transactions" = prTransactionCodes."Special Transactions"::Pension)
                         and (prTransactionCodes.Welfare = false) then begin
                            curTransAmount := 0;
                        end;
                        //Get the posting Details
                        JournalPostingType := JournalPostingType::" ";
                        JournalAc := '';
                        if prTransactionCodes.Subledger <> prTransactionCodes.Subledger::" " then begin
                            //IF prTransactionCodes.Subledger=prTransactionCodes.Subledger::Customer THEN BEGIN
                            ////Customer.RESET;
                            // HrEmployee.GET(strEmpCode);
                            //   {
                            //Customer
                            if prTransactionCodes.Subledger = prTransactionCodes.Subledger::Customer then begin

                                //HrEmployee.GET(strEmpCode);
                                Customer.Reset;
                                Customer.SetRange(Customer."No.", strEmpCode);
                                if Customer.Find('-') then begin
                                    JournalAc := strEmpCode;
                                    JournalPostingType := JournalPostingType::Customer;
                                end;
                            end;

                            //FOR VENDOR
                            //***********************************
                            if prTransactionCodes.Subledger = prTransactionCodes.Subledger::Vendor then begin
                                HREmployes.Reset;
                                HREmployes.SetRange(HREmployes."No.", strEmpCode);
                                if HREmployes.Find('-') then begin
                                    JournalAc := prEmployeeTransactions."Subledger Account";
                                    JournalPostingType := JournalPostingType::Vendor;
                                end;
                            end;

                        end else begin
                            JournalAc := prTransactionCodes."GL Account";
                            JournalPostingType := JournalPostingType::"G/L Account";
                        end;

                        //End posting Details
                        ProcessInterest(prEmployeeTransactions);
                        //Loan Calculation is Amortized do Calculations here -Monthly Principal and Interest Keeps on Changing
                        /*  if (prTransactionCodes."coop parameters" = prTransactionCodes."coop parameters"::loan) then begin
                              curloanInt := 0;
                              curloanInt := prEmployeeTransactions."Interest Amount";
                              if curloanInt <> 0 then begin
                                  PREmpTrans_2.reset;
                                  PREmpTrans_2.setrange("Employee Code", strEmpCode);
                                  PREmpTrans_2.setrange("Transaction Code", prEmployeeTransactions."Transaction Code" + '-INT');
                                  if PREmpTrans_2.findfirst then begin
                                      PREmpTrans_2.amount := curloanint;
                                      PREmpTrans_2.modify;
                                  end else begin
                                      PREmpTrans_2.init;
                                      PREmpTrans_2.validate("Employee Code", strEmpCode);
                                      PREmpTrans_2.validate("transaction code", prEmployeeTransactions."Transaction Code" + '-INT');
                                      PREmpTrans_2.amount := curloanInt;
                                      PREmpTrans_2.insert(true);
                                  end;
                              end;
                          end;*/
                        //Loan Calculation Amortized

                        case prTransactionCodes."Balance Type" of //[0=None, 1=Increasing, 2=Reducing]
                            prTransactionCodes."Balance Type"::None:
                                curTransBalance := 0;
                            prTransactionCodes."Balance Type"::Increasing:
                                begin
                                    //Added Dann
                                    if prTransactionCodes."Special Transactions" <> prTransactionCodes."Special Transactions"::"Defined Contribution"
                                    then begin
                                        curTransAmount := prEmployeeTransactions.Amount;
                                    end;
                                    //Added Dann
                                    curTransBalance := prEmployeeTransactions.Balance + curTransAmount;
                                end;
                            prTransactionCodes."Balance Type"::Reducing:
                                begin
                                    //curTransBalance := prEmployeeTransactions.Balance - curTransAmount;
                                    if prEmployeeTransactions.Balance < prEmployeeTransactions.Amount then begin
                                        curTransAmount := prEmployeeTransactions.Balance;
                                        curTransBalance := 0;
                                    end else begin
                                        //Added Dann
                                        curTransAmount := prEmployeeTransactions.Amount;
                                        //Added Dann

                                        curTransBalance := prEmployeeTransactions.Balance - curTransAmount;
                                    end;
                                    if curTransBalance < 0 then begin
                                        curTransAmount := 0;
                                        curTransBalance := 0;
                                    end;
                                end
                        end;
                        if curTransAmount > 0 then
                            curTotalDeductions := curTotalDeductions + curTransAmount; //Sum-up all the deductions
                        curTransAmount := curTransAmount;
                        curTransBalance := curTransBalance;
                        strTransDescription := prTransactionCodes."Transaction Name";

                        TGroup := 'DEDUCTION';
                        TGroupOrder := 8;
                        TSubGroupOrder := 0;
                        prTransactionCodeB.Get(prEmployeeTransactions."Transaction Code");
                        fnUpdatePeriodTrans(strEmpCode, prEmployeeTransactions."Transaction Code", TGroup, TGroupOrder, TSubGroupOrder,
                         strTransDescription, curTransAmount, curTransBalance, intMonth,
                         intYear, prEmployeeTransactions.Membership, prEmployeeTransactions."Reference No", SelectedPeriod, Dept,
                         JournalAc, JournalPostAs::Credit, JournalPostingType, prEmployeeTransactions."Loan Number",
                         prTransactionCodes."coop parameters", false, PostInGlobal::CBS, TransactionType::Deduction, prTransactionCodeB."Show on Payroll Summary", prTransactionCodeB."P10 Transaction Type");


                        //Create Employer Deduction
                        if (prTransactionCodes."Employer Deduction") or (prTransactionCodes."Include Employer Deduction") then begin
                            if prTransactionCodes."Is Formula for employer" <> '' then begin
                                strExtractedFrml := fnPureFormula(strEmpCode, intMonth, intYear, prTransactionCodes."Is Formula for employer");
                                curTransAmount := fnFormulaResult(strExtractedFrml); //Get the calculated amount
                                if prTransactionCodes."GL Employee Account" = '' then
                                    Error('You have to specify the Employer Expense account for %1', prTransactionCodes."Transaction Code");
                                prEmployeeTransactions."Employer Amount" := curTransAmount;
                                prEmployeeTransactions.Modify(true);
                            end else begin
                                curTransAmount := prEmployeeTransactions."Employer Amount";
                            end;
                            if curTransAmount > 0 then
                                fnUpdateEmployerDeductions(strEmpCode, prEmployeeTransactions."Transaction Code",
                                 'EMP', TGroupOrder, TSubGroupOrder, '', curTransAmount, 0, intMonth, intYear,
                                  prEmployeeTransactions.Membership, prEmployeeTransactions."Reference No", SelectedPeriod, prTransactionCodes."GL Employee Account",
                                  prTransactionCodes."GL Account", prTransactionCodes."Show on Payroll Summary");

                            //Added Dann
                            //Update Balance on PR Period Transaction Table with Pension Contributed from Employer
                            // PRPeriodTrans.Reset;
                            // PRPeriodTrans.SetRange(PRPeriodTrans."Employee Code", strEmpCode);
                            // PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Code", prEmployeeTransactions."Transaction Code");
                            // PRPeriodTrans.SetRange(PRPeriodTrans."Payroll Period", SelectedPeriod);
                            // if PRPeriodTrans.Find('-') then begin
                            //     if PRPeriodTrans.Balance <> 0 then PRPeriodTrans.Balance += curTransAmount;
                            //     PRPeriodTrans.Modify;
                            // end;
                            //Added Dann

                        end;
                    END;
                end;

            until prEmployeeTransactions.Next = 0;
            //GET TOTAL DEDUCTIONS
            curTransBalance := 0;
            strTransCode := 'TOT-DED';
            strTransDescription := 'TOTAL DEDUCTION';
            TGroup := 'DEDUCTION';
            TGroupOrder := 8;
            TSubGroupOrder := 9;
            fnUpdatePeriodTrans(strEmpCode, strTransCode, TGroup, TGroupOrder, TSubGroupOrder,
              strTransDescription, curTotalDeductions, curTransBalance, intMonth, intYear,
              prEmployeeTransactions.Membership, prEmployeeTransactions."Reference No", SelectedPeriod, Dept,
              '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", TransactionType::Deduction, false, P10TransactionType::" ");

            //END GET TOTAL DEDUCTIONS
        end;

        // RONO
        PRPeriodTrans.Reset();
        PRPeriodTrans.SetRange(PRPeriodTrans."Employee Code", strEmpCode);
        PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Code", 'DEDUCTIONS');
        PRPeriodTrans.SetRange(PRPeriodTrans."Payroll Period", SelectedPeriod);
        if PRPeriodTrans.FindSet() then begin
            repeat
                IansTotalDeduction := PRPeriodTrans.Amount;
            until PRPeriodTrans.Next = 0;
        end;
        curNetPay := curGrossPay - (curNSSF + curSHIF + curNHFAmount + curPayeArrears + curTotalDeductions);//-curIncludeinNet;                                                                                                         //...Excess pension is only used for tax. Staff is not paid the amount hence substract it
        curNetPay := curNetPay; //- curExcessPension

        //>Nett = Nett - cSumEmployerDeductions
        //...Employer Deductions are used for reporting as cost to company BUT dont affect Net pay
        curNetPay := curNetPay - curTotCompanyDed; //******Get Company Deduction*****

        //curNetRnd_Effect := curNetPay - PayrollRounding(curNetPay);
        curNetPay := PayrollRounding(curNetPay); //Check here
        curTransAmount := curNetPay;
        strTransDescription := 'Net Pay';
        TGroup := 'NET PAY';
        TGroupOrder := 9;
        TSubGroupOrder := 0;


        fnUpdatePeriodTrans(strEmpCode, 'NPAY', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
        curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
        PayablesAcc, JournalPostAs::Credit, JournalPostingType::"G/L Account", '', CoopParameters::none, true, PostInGlobal::ERP, TransactionType::Income, true, P10TransactionType::" ");

        fnUpdateP9Table(strEmpCode, curBasicPay, curTotAllowances, 0, 0, curDefinedContrib, curOOI, curGrossPay, curTaxablePay, curTaxCharged,
                        curInsuranceReliefAmount, curReliefPersonal, curPAYE, curNSSF, curSHIF, curTotalDeductions, curNetPay, SelectedPeriod);
        LessThanAThird := LessthanathirdRule(strEmpCode, SelectedPeriod, curBasicPay, curNetPay);

    end;

    [Scope('Onprem')]
    procedure fnBasicPayProrated(strEmpCode: Code[20]; Month: Integer; Year: Integer; BasicSalary: Decimal; DaysWorked: Integer; DaysInMonth: Integer) ProratedAmt: Decimal
    begin
        ProratedAmt := ((DaysWorked / DaysInMonth) * BasicSalary);
        ProratedAmt := PayrollRounding(ProratedAmt);
    end;

    Procedure ProratePay(PayPeriod: Date; AllowanceAmount: Decimal; StartDate: Date; EndDate: Date) ProratedAmt: Decimal
    var
        EndMonth: Date;
        DaysInMonth: Decimal;
        EligibleDays: Decimal;
    begin
        if AllowanceAmount <= 0 then
            exit(0);
        EndMonth := CALCDATE('<CM>', PayPeriod);
        DaysInMonth := (EndMonth - Payperiod) + 1;
        if (StartDate < PayPeriod) and (EndDate < PayPeriod) then
            exit;
        if (StartDate > EndMonth) then
            exit;
        if (StartDate <= PayPeriod) and (EndDate >= EndMonth) then
            exit(allowanceAmount);
        if (StartDate > PayPeriod) and (EndDate < PayPeriod) then begin
            EligibleDays := (EndDate - StartDate) + 1;
            ProratedAmt := (EligibleDays / DaysInMonth) * AllowanceAmount;
            ProratedAmt := PayrollRounding(ProratedAmt);
            exit(ProratedAmt);
        end;
        if (StartDate <= PayPeriod) and (EndDate < EndMonth) then begin
            EligibleDays := (EndDate - PayPeriod) + 1;
            EligibleDays := EligibleDays - 1;
            ProratedAmt := ((EligibleDays / DaysInMonth) * AllowanceAmount);
            ProratedAmt := PayrollRounding(ProratedAmt);
        end;
        if (StartDate > PayPeriod) and (EndDate >= EndMonth) then begin
            EligibleDays := (EndMonth - StartDate) + 1;
            ProratedAmt := ((EligibleDays / DaysInMonth) * AllowanceAmount);
            ProratedAmt := PayrollRounding(ProratedAmt);
        end;
        ProratedAmt := ((EligibleDays / DaysInMonth) * AllowanceAmount);
        ProratedAmt := PayrollRounding(ProratedAmt);
        if ProratedAmt < 0 then
            ProratedAmt := 0;
        exit(ProratedAmt);
    end;

    [Scope('Onprem')]
    procedure fnDaysInMonth(dtDate: Date) DaysInMonth: Integer
    var
        Day: Integer;
        SysDate: Record Date;
        Expr1: Text[30];
        FirstDay: Date;
        LastDate: Date;
        TodayDate: Date;
    begin
        TodayDate := dtDate;

        Day := Date2DMY(TodayDate, 1);
        Expr1 := Format(-Day) + 'D+1D';
        FirstDay := CalcDate(Expr1, TodayDate);
        LastDate := CalcDate('1M-1D', FirstDay);

        SysDate.Reset;
        SysDate.SetRange(SysDate."Period Type", SysDate."Period Type"::Date);
        SysDate.SetRange(SysDate."Period Start", FirstDay, LastDate);
        SysDate.SetFilter(SysDate."Period No.", '1..7');
        if SysDate.Find('-') then
            DaysInMonth := SysDate.Count;
    end;

    [Scope('Onprem')]
    procedure fnUpdatePeriodTrans(EmpCode: Code[20]; TCode: Code[20]; TGroup: Code[20]; GroupOrder: Integer; SubGroupOrder: Integer; Description: Text[50]; curAmount: Decimal; curBalance: Decimal; Month: Integer; Year: Integer; mMembership: Text[30]; ReferenceNo: Text[30]; dtOpenPeriod: Date; Department: Code[50]; JournalAC: Code[20]; PostAs: Option " ",Debit,Credit; JournalACType: Option " ","G/L Account",Customer,Vendor; LoanNo: Code[20]; CoopParam: Option "none",shares,loan,"loan Interest","Emergency loan","Emergency loan Interest","School Fees loan","School Fees loan Interest",Welfare,Pension; PostToJournal: Boolean; PostIn: Option " ",ERP,CBS; TransactionType: Enum "Payroll Transaction Type"; ShowinSummay: Boolean; P10TransactionType: Enum "P10 Transaction Type")
    var
        PRPeriodTransactions: Record "Payroll Period Transaction";
        PRPeriodTransactionsB: Record "Payroll Period Transaction";
        curNetPay_2: Decimal;
        EmployeeLocal: Record Employee;
        PayrollTransactionCodeLocal: Record "Payroll Transaction Code";
        PaymentSuspended: Boolean;
        AmountHeld: Decimal;
        BPayHeld: Decimal;
        ReasonForHold: Text;
    begin
        if curAmount <= 0 then exit;

        PaymentSuspended := false;
        AmountHeld := 0;
        BPayHeld := 0;
        //Determine if payment is suspended
        if EmployeeLocal.Get(EmpCode) then
            PaymentSuspended := EmployeeLocal."Suspend Pay";

        if PaymentSuspended then begin
            if PayrollTransactionCodeLocal.Get(TCode) then
                if PayrollTransactionCodeLocal."Subject To Suspension" then begin
                    EmployeeLocal.TestField("Percentage To Hold");
                    AmountHeld := (EmployeeLocal."Percentage To Hold" / 100) * curAmount;
                    curAmount := curAmount - AmountHeld;
                end else begin
                    curAmount := curAmount;
                end;

            if TCode = 'BPAY' then
                if EmployeeLocal.Get(EmpCode) then begin
                    EmployeeLocal.TestField("Percentage To Hold");
                    EmployeeLocal.TestField("Reason For Pay Suspension");
                    ReasonForHold := EmployeeLocal."Reason For Pay Suspension";
                    AmountHeld := (EmployeeLocal."Percentage To Hold" / 100) * curAmount;
                    curAmount := curAmount - AmountHeld;
                end;
        end;


        if (curAmount = 0) and (AmountHeld = 0) then
            exit;
        //Determine if payment is suspended
        PRPeriodTransactions.Init;
        PRPeriodTransactions."Employee Code" := EmpCode;
        PRPeriodTransactions.Validate("Employee Code");
        PRPeriodTransactions."Transaction Code" := TCode;
        PRPeriodTransactions."Group Text" := TGroup;
        PRPeriodTransactions."Transaction Name" := Description;
        PRPeriodTransactions.Amount := PayrollRounding(curAmount);
        PRPeriodTransactions.Balance := curBalance;
        PRPeriodTransactions."Original Amount" := PayrollRounding(PRPeriodTransactions.Balance);
        PRPeriodTransactions."Group Order" := GroupOrder;
        PRPeriodTransactions."Sub Group Order" := SubGroupOrder;
        PRPeriodTransactions.Membership := mMembership;
        PRPeriodTransactions."Reference No" := ReferenceNo;
        PRPeriodTransactions."Period Month" := Month;
        PRPeriodTransactions."Period Year" := Year;
        PRPeriodTransactions."Payroll Period" := dtOpenPeriod;
        PRPeriodTransactions."Department Code" := PRPeriodTransactions.Department;
        PRPeriodTransactions."Journal Account Type" := JournalACType;
        PRPeriodTransactions."Post As" := PostAs;
        PRPeriodTransactions."Journal Account Code" := JournalAC;
        PRPeriodTransactions."Loan Number" := LoanNo;
        PRPeriodTransactions."coop parameters" := CoopParam;
        PRPeriodTransactions."Amount Held" := AmountHeld;
        PRPeriodTransactions."Reason For Hold" := ReasonForHold;
        PRPeriodTransactions."Payment Held" := PaymentSuspended;
        PRPeriodTransactions."Post To Journal" := PostToJournal;
        PRPeriodTransactions."Post In" := PostIn;
        PRPeriodTransactions."Show in Summary" := ShowinSummay;
        if PayrollTransactionCodeLocal.Get(PRPeriodTransactions."Transaction Code") then
            if PayrollTransactionCodeLocal."Special Transactions" in [PayrollTransactionCodeLocal."Special Transactions"::"Imprest Recovery"] then
                PRPeriodTransactions.Subledger := PRPeriodTransactions.Subledger::Employee;
        if TGroup = 'EMPLOYER' then
            PRPeriodTransactions."Company Deduction" := true;
        PRPeriodTransactions."Transaction Type" := TransactionType;
        PRTransCode.Reset;
        PRTransCode.SetRange(PRTransCode."Transaction Code", TCode);
        if PRTransCode.FindFirst() then begin
            PRPeriodTransactions."Transaction Type" := PRTransCode."Transaction Type";
            PRPeriodTransactions."Show in Summary" := PRTransCode."Show on Payroll Summary";
        end;
        if Tcode = 'FRBEN' then begin
            PRPeriodTransactions."Market Rate" := curLoanMarketRate;
        end;
        IF PRPeriodTransactionsB.Get(EmpCode, Tcode, Month, Year, '', '') then begin

            PRPeriodTransactionsB.Balance := curBalance;
            PRPeriodTransactionsB.Amount := curAmount;
            PRPeriodTransactionsB.modify
        end
        else
            PRPeriodTransactions.Insert;
        //Update the prEmployee Transactions  with the Amount
        fnUpdateEmployeeTrans(PRPeriodTransactions."Employee Code", PRPeriodTransactions."Transaction Code", PRPeriodTransactions.Amount, PRPeriodTransactions."Period Month", PRPeriodTransactions."Period Year", PRPeriodTransactions."Payroll Period");
    end;

    [Scope('Onprem')]
    procedure fnGetSpecialTransAmount(strEmpCode: Code[20]; intMonth: Integer; intYear: Integer; intSpecTransID: Option Ignore,"Defined Contribution","Home Ownership Savings Plan","Life Insurance","Owner Occupier Interest","Prescribed Benefit","Salary Arrears","Staff Loan","Value of Quarters",Mortgage,Pension,"Mortgage Relief"; blnCompDedc: Boolean) SpecialTransAmount: Decimal
    var
        prEmployeeTransactions: Record "Payroll Employee Transaction";
        prTransactionCodes: Record "Payroll Transaction Code";
        strExtractedFrml: Text[250];
        MortgageInterest: Decimal;
        MortgageRelief: Decimal;
    begin
        SpecialTransAmount := 0;
        prTransactionCodes.Reset;
        prTransactionCodes.SetRange(prTransactionCodes."Special Transactions", intSpecTransID);
        if prTransactionCodes.FindSet() then begin
            repeat
                prEmployeeTransactions.Reset;
                prEmployeeTransactions.SetRange(prEmployeeTransactions."Employee Code", strEmpCode);
                prEmployeeTransactions.SetRange(prEmployeeTransactions."Transaction Code", prTransactionCodes."Transaction Code");
                prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Month", intMonth);
                prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Year", intYear); //Added DW to not process Stopped Transactions
                if prEmployeeTransactions.Find('-') then begin
                    //Ignore,Defined Contribution,Home Ownership Savings Plan,Life Insurance,
                    //Owner Occupier Interest,Prescribed Benefit,Salary Arrears,Staff Loan,Value of Quarters
                    case intSpecTransID of
                        intSpecTransID::"Defined Contribution":
                            if prTransactionCodes."Is Formula" then begin
                                strExtractedFrml := '';
                                strExtractedFrml := fnPureFormula(strEmpCode, intMonth, intYear, prTransactionCodes.Formula);
                                SpecialTransAmount := SpecialTransAmount + (fnFormulaResult(strExtractedFrml)); //Get the calculated amount for the Special Transaction
                            end else
                                SpecialTransAmount := SpecialTransAmount + prEmployeeTransactions.Amount;

                        intSpecTransID::"Life Insurance":
                            begin
                                SpecialTransAmount := SpecialTransAmount + ((curReliefInsurance / 100) * prEmployeeTransactions.Amount);
                            end;
                        /*
                        intSpecTransID::"Owner Occupier Interest":
                              SpecialTransAmount := SpecialTransAmount+prEmployeeTransactions.Amount;

                          SpecialTransAmount :=SpecialTransAmount+prEmployeeTransactions.Balance;//gr
                          */
                        intSpecTransID::"Owner Occupier Interest":
                            SpecialTransAmount := prEmployeeTransactions.Amount;


                        intSpecTransID::"Home Ownership Savings Plan":
                            begin
                                SpecialTransAmount := SpecialTransAmount + prEmployeeTransactions.Balance;
                                //Modified Dann
                                if SpecialTransAmount > 4000 then SpecialTransAmount := 4000;
                            end;
                        intSpecTransID::Pension:
                            begin
                                SpecialTransAmount := SpecialTransAmount + ((curReliefPension / 100) * prEmployeeTransactions.Balance);
                                if SpecialTransAmount > curMaxPensionContrib then SpecialTransAmount := curMaxPensionContrib
                            end;


                        intSpecTransID::Mortgage:
                            begin
                                // SpecialTransAmount := SpecialTransAmount + curReliefMorgage;

                                // if SpecialTransAmount > curReliefMorgage then begin
                                //     SpecialTransAmount := curReliefMorgage
                                // end;
                                MortgageInterest := (prTransactionCodes."Interest Rate" / 100);
                                MortgageRelief := ((prTransactionCodes."Interest Rate" / 100) * prEmployeeTransactions.Balance) / 12;
                                SpecialTransAmount := MortgageRelief;
                            end;
                        intSpecTransID::"Mortgage Relief":
                            begin
                                //Intrest = 6%/12 * Curr Balance
                                MortgageInterest := (prTransactionCodes."Interest Rate" / 100);
                                MortgageRelief := ((prTransactionCodes."Interest Rate" / 100) * prEmployeeTransactions.Balance) / 12;
                                MortgageRelief := Round(MortgageRelief, 1, '<');
                                SpecialTransAmount := MortgageRelief;
                            end;
                    end;
                end;
            until prTransactionCodes.Next = 0;
        end;
        SpecialTransAmount := PayrollRounding(SpecialTransAmount);
    end;

    [Scope('Onprem')]
    procedure fnGetEmployeePaye(curTaxablePay: Decimal; IsSecondaryEmployee: Boolean) PAYE: Decimal
    var
        prPAYE: Record "Payroll PAYE";
        curTempAmount: Decimal;
        KeepCount: Integer;
    begin
        KeepCount := 0;
        if not IsSecondaryEmployee then begin
            prPAYE.Reset;
            if prPAYE.FindFirst then begin
                if curTaxablePay < prPAYE."PAYE Tier" then exit;
                repeat
                    KeepCount += 1;
                    curTempAmount := curTaxablePay;
                    if curTaxablePay = 0 then exit;
                    if KeepCount = prPAYE.Count then   //this is the last record or loop
                        curTaxablePay := curTempAmount
                    else
                        if curTempAmount >= prPAYE."PAYE Tier" then
                            curTempAmount := prPAYE."PAYE Tier"
                        else
                            curTempAmount := curTempAmount;

                    PAYE := PAYE + (curTempAmount * (prPAYE.Rate / 100));
                    curTaxablePay := curTaxablePay - curTempAmount;
                until prPAYE.Next = 0;
            end;
        end else
            PAYE := curTaxablePay * 0.35;
        exit(PayrollRounding(PAYE));
    end;

    [Scope('Onprem')]
    procedure fnGetEmployeeSHIF(curBaseAmount: Decimal) SHIF: Decimal
    var
        prVitalSetupb: Record "Payroll Vital Setup";
    begin
        prVitalSetupb.Get();
        prVitalSetupb.TestField("SHIF %");
        SHIF := (prVitalSetupb."SHIF %" / 100) * curBaseAmount;
        exit(PayrollRounding(SHIF));
    end;

    [Scope('Onprem')]
    procedure fnPureFormula(strEmpCode: Code[20]; intMonth: Integer; intYear: Integer; strFormula: Text[250]) Formula: Text[250]
    var
        Where: Text[30];
        Which: Text[30];
        i: Integer;
        TransCode: Code[20];
        Char: Text[1];
        FirstBracket: Integer;
        StartCopy: Boolean;
        FinalFormula: Text[250];
        TransCodeAmount: Decimal;
        AccSchedLine: Record "Acc. Schedule Line";
        ColumnLayout: Record "Column Layout";
        CalcAddCurr: Boolean;
        AccSchedMgt: Codeunit AccSchedManagement;
    begin
        TransCode := '';
        for i := 1 to StrLen(strFormula) do begin
            Char := CopyStr(strFormula, i, 1);
            if Char = '[' then StartCopy := true;

            if StartCopy then TransCode := TransCode + Char;
            //Copy Characters as long as is not within []
            if not StartCopy then
                FinalFormula := FinalFormula + Char;
            if Char = ']' then begin
                StartCopy := false;
                //Get Transcode
                Where := '=';
                Which := '[]';
                TransCode := DelChr(TransCode, Where, Which);
                //Get TransCodeAmount
                TransCodeAmount := fnGetTransAmount(strEmpCode, TransCode, intMonth, intYear);
                //Reset Transcode
                TransCode := '';
                //Get Final Formula
                FinalFormula := FinalFormula + Format(TransCodeAmount);
                //End Get Transcode
            end;
        end;
        Formula := FinalFormula;
    end;

    [Scope('Onprem')]
    procedure fnGetTransAmount(strEmpCode: Code[20]; strTransCode: Code[20]; intMonth: Integer; intYear: Integer) TransAmount: Decimal
    var
        prEmployeeTransactions: Record "Payroll Employee Transaction";
        prPeriodTransactions: Record "Payroll Period Transaction";
    begin
        prEmployeeTransactions.Reset;
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Employee Code", strEmpCode);
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Transaction Code", strTransCode);
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Month", intMonth);
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Year", intYear); //Added DW to not process Stopped Transactions
        if prEmployeeTransactions.FindFirst then
            TransAmount := prEmployeeTransactions.Balance;

        if TransAmount = 0 then begin
            prPeriodTransactions.Reset;
            prPeriodTransactions.SetRange(prPeriodTransactions."Employee Code", strEmpCode);
            prPeriodTransactions.SetRange(prPeriodTransactions."Transaction Code", strTransCode);
            prPeriodTransactions.SetRange(prPeriodTransactions."Period Month", intMonth);
            prPeriodTransactions.SetRange(prPeriodTransactions."Period Year", intYear);
            if prPeriodTransactions.FindFirst then
                TransAmount := prPeriodTransactions.Amount;
        end;
    end;

    procedure fnFormulaResult(strFormula: Text[250]) Results: Decimal
    var
        AccSchedLine: Record "Acc. Schedule Line";
        ColumnLayout: Record "Column Layout";
        CalcAddCurr: Boolean;
        AccSchedMgt: Codeunit "AccSchedManagement Ext";
    begin
        Results := AccSchedMgt.EvaluateExpression(true, strFormula, AccSchedLine, ColumnLayout, CalcAddCurr);
    end;

    [Scope('Onprem')]
    procedure fnClosePayrollPeriod(dtOpenPeriod: Date) Closed: Boolean
    var
        dtNewPeriod: Date;
        intNewMonth: Integer;
        intNewYear: Integer;
        prEmployeeTransactions: Record "Payroll Employee Transaction";
        prPeriodTransactions: Record "Payroll Period Transaction";
        intMonth: Integer;
        intYear: Integer;
        prTransactionCodes: Record "Payroll Transaction Code";
        curTransAmount: Decimal;
        curTransBalance: Decimal;
        prEmployeeTrans: Record "Payroll Employee Transaction";
        prPayrollPeriods: Record "Payroll Periods";
        prNewPayrollPeriods: Record "Payroll Periods";
        CreateTrans: Boolean;
    begin
        //MESSAGE('Also include function to reset No. of days worked');
        dtNewPeriod := CalcDate('1M', dtOpenPeriod);
        intNewMonth := Date2DMY(dtNewPeriod, 2);
        intNewYear := Date2DMY(dtNewPeriod, 3);

        intMonth := Date2DMY(dtOpenPeriod, 2);
        intYear := Date2DMY(dtOpenPeriod, 3);

        prEmployeeTransactions.Reset;
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Month", intMonth);
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Year", intYear);
        if prEmployeeTransactions.Find('-') then begin
            repeat
                prTransactionCodes.Reset;
                prTransactionCodes.SetRange(prTransactionCodes."Transaction Code", prEmployeeTransactions."Transaction Code");
                if prTransactionCodes.FindFirst() then begin
                    // with prTransactionCodes do begin
                    case prTransactionCodes."Balance Type" of
                        prTransactionCodes."Balance Type"::None:
                            begin
                                curTransAmount := prEmployeeTransactions.Balance;
                                curTransBalance := 0;
                            end;
                        prTransactionCodes."Balance Type"::Increasing:
                            begin
                                curTransAmount := prEmployeeTransactions.Balance;
                                curTransBalance := prEmployeeTransactions."Original Amount" + prEmployeeTransactions.Balance;
                                //****

                            end;
                        prTransactionCodes."Balance Type"::Reducing:
                            begin
                                curTransAmount := prEmployeeTransactions.Balance;
                                if prEmployeeTransactions."Original Amount" < prEmployeeTransactions.Balance then begin
                                    curTransAmount := prEmployeeTransactions."Original Amount";
                                    curTransBalance := 0;
                                end else begin
                                    curTransBalance := prEmployeeTransactions."Original Amount" - prEmployeeTransactions.Balance;
                                end;
                                if curTransBalance < 0 then begin
                                    curTransAmount := 0;
                                    curTransBalance := 0;
                                end;
                            end;
                    end;

                end;
            until prEmployeeTransactions.Next = 0;
        end;

        //Update the Period as Closed
        prPayrollPeriods.Reset;
        prPayrollPeriods.SetRange(prPayrollPeriods."Period Month", intMonth);
        prPayrollPeriods.SetRange(prPayrollPeriods."Period Year", intYear);
        prPayrollPeriods.SetRange(prPayrollPeriods.Closed, false);
        if prPayrollPeriods.Find('-') then begin
            prPayrollPeriods.Closed := true;
            prPayrollPeriods."Closed On" := Today;
            prPayrollPeriods."Closed By" := UserId;
            prPayrollPeriods.Modify;
        end;

        //Enter a New Period
        prNewPayrollPeriods.Init;
        prNewPayrollPeriods."Period Month" := intNewMonth;
        prNewPayrollPeriods."Period Year" := intNewYear;
        prNewPayrollPeriods."Period Name" := Format(dtNewPeriod, 0, '<Month Text>') + '' + Format(intNewYear);
        prNewPayrollPeriods."Start Date" := dtNewPeriod;
        prNewPayrollPeriods."Opened By" := UserId;
        prNewPayrollPeriods.Closed := false;
        prNewPayrollPeriods.Insert;

        //Effect the transactions for the P9
        fnP9PeriodClosure(intMonth, intYear, dtOpenPeriod);

        //Take all the Negative pay (Net) for the current month & treat it as a deduction in the new period
        fnGetNegativePay(intMonth, intYear, dtOpenPeriod);


        /*
        //Reset no. of days worked for casuals
        PRSalCard.RESET;
        PRSalCard.SETRANGE(PRSalCard."Employee Contract Type",'CASUALS');
        IF PRSalCard.FIND('-') THEN
        BEGIN
            REPEAT
                PRSalCard."No. of Days Worked":=0;
                PRSalCard.MODIFY;
            UNTIL PRSalCard.NEXT = 0;
        END;
        */

    end;

    [Scope('Onprem')]
    procedure fnGetNegativePay(intMonth: Integer; intYear: Integer; dtOpenPeriod: Date)
    var
        prEmployeeTransactions: Record "Payroll Employee Transaction";
        prPeriodTransactions: Record "Payroll Period Transaction";
        intNewMonth: Integer;
        intNewYear: Integer;
        dtNewPeriod: Date;
    begin
        dtNewPeriod := CalcDate('1M', dtOpenPeriod);
        intNewMonth := Date2DMY(dtNewPeriod, 2);
        intNewYear := Date2DMY(dtNewPeriod, 3);

        prPeriodTransactions.Reset;
        prPeriodTransactions.SetRange(prPeriodTransactions."Period Month", intMonth);
        prPeriodTransactions.SetRange(prPeriodTransactions."Period Year", intYear);
        prPeriodTransactions.SetRange(prPeriodTransactions."Group Order", 9);
        prPeriodTransactions.SetFilter(prPeriodTransactions.Amount, '<0');

        if prPeriodTransactions.Find('-') then begin
            repeat
                prEmployeeTransactions.Init;
                prEmployeeTransactions."Employee Code" := prPeriodTransactions."Employee Code";
                prEmployeeTransactions."Transaction Code" := 'NEGP';
                prEmployeeTransactions."Transaction Name" := 'Negative Pay';
                prEmployeeTransactions.Balance := prPeriodTransactions.Amount;
                prEmployeeTransactions."Original Amount" := 0;
                prEmployeeTransactions."Period Month" := intNewMonth;
                prEmployeeTransactions."Period Year" := intNewYear;
                prEmployeeTransactions."Payroll Period" := dtNewPeriod;
                prEmployeeTransactions.Insert;
            until prPeriodTransactions.Next = 0;
        end;
    end;

    [Scope('Onprem')]
    procedure fnP9PeriodClosure(intMonth: Integer; intYear: Integer; dtCurPeriod: Date)
    var
        P9EmployeeCode: Code[20];
        P9BasicPay: Decimal;
        P9Allowances: Decimal;
        P9Benefits: Decimal;
        P9ValueOfQuarters: Decimal;
        P9DefinedContribution: Decimal;
        P9OwnerOccupierInterest: Decimal;
        P9GrossPay: Decimal;
        P9TaxablePay: Decimal;
        P9TaxCharged: Decimal;
        P9InsuranceRelief: Decimal;
        P9TaxRelief: Decimal;
        P9Paye: Decimal;
        P9NSSF: Decimal;
        P9SHIF: Decimal;
        P9Deductions: Decimal;
        P9NetPay: Decimal;
        prPeriodTransactions: Record "Payroll Period Transaction";
        prEmployee: Record Employee;
    begin
        P9BasicPay := 0;
        P9Allowances := 0;
        P9Benefits := 0;
        P9ValueOfQuarters := 0;
        P9DefinedContribution := 0;
        P9OwnerOccupierInterest := 0;
        P9GrossPay := 0;
        P9TaxablePay := 0;
        P9TaxCharged := 0;
        P9InsuranceRelief := 0;
        P9TaxRelief := 0;
        P9Paye := 0;
        P9NSSF := 0;
        P9SHIF := 0;
        P9Deductions := 0;
        P9NetPay := 0;

        prEmployee.Reset;
        prEmployee.SetRange(prEmployee.Status, prEmployee.Status::Active);
        //prEmployee.SETFILTER(prEmployee."Employee Contract Type",'<>%1','CASUALS'); //Remove
        if prEmployee.Find('-') then begin
            repeat

                P9BasicPay := 0;
                P9Allowances := 0;
                P9Benefits := 0;
                P9ValueOfQuarters := 0;
                P9DefinedContribution := 0;
                P9OwnerOccupierInterest := 0;
                P9GrossPay := 0;
                P9TaxablePay := 0;
                P9TaxCharged := 0;
                P9InsuranceRelief := 0;
                P9TaxRelief := 0;
                P9Paye := 0;
                P9NSSF := 0;
                P9SHIF := 0;
                P9Deductions := 0;
                P9NetPay := 0;

                prPeriodTransactions.Reset;
                prPeriodTransactions.SetRange(prPeriodTransactions."Employee Code", prEmployee."No.");
                prPeriodTransactions.SetRange(prPeriodTransactions."Payroll Period", dtCurPeriod);
                if prPeriodTransactions.Find('-') then begin
                    repeat
                        case prPeriodTransactions."Group Order" of
                            1: //Basic pay & Arrears
                                begin
                                    if prPeriodTransactions."Sub Group Order" = 1 then P9BasicPay := prPeriodTransactions.Amount; //Basic Pay
                                    if prPeriodTransactions."Sub Group Order" = 2 then P9BasicPay := P9BasicPay + prPeriodTransactions.Amount; //Basic Pay Arrears
                                end;
                            3:  //Allowances
                                begin
                                    P9Allowances := P9Allowances + prPeriodTransactions.Amount
                                end;
                            4: //Gross Pay
                                begin
                                    P9GrossPay := prPeriodTransactions.Amount
                                end;
                            6: //Taxation
                                begin
                                    if prPeriodTransactions."Sub Group Order" = 1 then P9DefinedContribution := prPeriodTransactions.Amount; //Defined Contribution
                                    if prPeriodTransactions."Sub Group Order" = 9 then P9TaxRelief := prPeriodTransactions.Amount; //Tax Relief
                                    if prPeriodTransactions."Sub Group Order" = 8 then P9InsuranceRelief := prPeriodTransactions.Amount; //Insurance Relief
                                    if prPeriodTransactions."Sub Group Order" = 6 then P9TaxablePay := prPeriodTransactions.Amount; //Taxable Pay
                                    if prPeriodTransactions."Sub Group Order" = 7 then P9TaxCharged := prPeriodTransactions.Amount; //Tax Charged
                                end;
                            7: //Statutories
                                begin
                                    if prPeriodTransactions."Sub Group Order" = 1 then P9NSSF := prPeriodTransactions.Amount; //Nssf
                                    if prPeriodTransactions."Sub Group Order" = 2 then P9SHIF := prPeriodTransactions.Amount; //Nhif
                                    if prPeriodTransactions."Sub Group Order" = 3 then P9Paye := prPeriodTransactions.Amount; //paye
                                    if prPeriodTransactions."Sub Group Order" = 4 then P9Paye := P9Paye + prPeriodTransactions.Amount; //Paye Arrears
                                end;
                            8://Deductions
                                begin
                                    P9Deductions := P9Deductions + prPeriodTransactions.Amount;
                                end;
                            9: //NetPay
                                begin
                                    P9NetPay := prPeriodTransactions.Amount;
                                end;
                        end;
                    until prPeriodTransactions.Next = 0;
                end;
                //Update the P9 Details
                if P9NetPay <> 0 then
                    fnUpdateP9Table(prEmployee."No.", P9BasicPay, P9Allowances, P9Benefits, P9ValueOfQuarters, P9DefinedContribution,
                        P9OwnerOccupierInterest, P9GrossPay, P9TaxablePay, P9TaxCharged, P9InsuranceRelief, P9TaxRelief, P9Paye, P9NSSF,
                        P9SHIF, P9Deductions, P9NetPay, dtCurPeriod);

            until prEmployee.Next = 0;
        end;
    end;

    [Scope('Onprem')]
    procedure fnUpdateP9Table(P9EmployeeCode: Code[20]; P9BasicPay: Decimal; P9Allowances: Decimal; P9Benefits: Decimal; P9ValueOfQuarters: Decimal; P9DefinedContribution: Decimal; P9OwnerOccupierInterest: Decimal; P9GrossPay: Decimal; P9TaxablePay: Decimal; P9TaxCharged: Decimal; P9InsuranceRelief: Decimal; P9TaxRelief: Decimal; P9Paye: Decimal; P9NSSF: Decimal; P9SHIF: Decimal; P9Deductions: Decimal; P9NetPay: Decimal; dtCurrPeriod: Date)
    var
        prEmployeeP9Info: Record "Payroll Employee P9 Tax Info";
        intYear: Integer;
        intMonth: Integer;
    begin
        intMonth := Date2DMY(dtCurrPeriod, 2);
        intYear := Date2DMY(dtCurrPeriod, 3);

        prEmployeeP9Info.Reset;
        prEmployeeP9Info.Init;
        prEmployeeP9Info."Employee Code" := P9EmployeeCode;
        prEmployeeP9Info."Basic Pay" := P9BasicPay;
        prEmployeeP9Info.Allowances := P9Allowances;
        prEmployeeP9Info.Benefits := P9Benefits;
        prEmployeeP9Info."Value Of Quarters" := P9ValueOfQuarters;
        prEmployeeP9Info."Defined Contribution" := P9DefinedContribution;
        prEmployeeP9Info."Owner Occupier Interest" := P9OwnerOccupierInterest;
        prEmployeeP9Info."Gross Pay" := P9GrossPay;
        prEmployeeP9Info."Taxable Pay" := P9TaxablePay;
        prEmployeeP9Info."Tax Charged" := P9TaxCharged;
        prEmployeeP9Info."Insurance Relief" := P9InsuranceRelief;
        prEmployeeP9Info."Tax Relief" := P9TaxRelief;
        prEmployeeP9Info.PAYE := P9Paye;
        prEmployeeP9Info.NSSF := P9NSSF;
        prEmployeeP9Info.SHIF := P9SHIF;
        prEmployeeP9Info.Deductions := P9Deductions;
        prEmployeeP9Info."Net Pay" := P9NetPay;
        prEmployeeP9Info."Period Month" := intMonth;
        prEmployeeP9Info."Period Year" := intYear;
        prEmployeeP9Info."Payroll Period" := dtCurrPeriod;
        prEmployeeP9Info.Insert;
    end;

    [Scope('Onprem')]
    procedure fnDaysWorked(dtDate: Date; IsTermination: Boolean) DaysWorked: Integer
    var
        Day: Integer;
        SysDate: Record Date;
        Expr1: Text[30];
        FirstDay: Date;
        LastDate: Date;
        TodayDate: Date;
    begin
        TodayDate := dtDate;

        Day := Date2DMY(TodayDate, 1);
        Expr1 := Format(-Day) + 'D+1D';
        FirstDay := CalcDate(Expr1, TodayDate);
        LastDate := CalcDate('1M-1D', FirstDay);

        SysDate.Reset;
        SysDate.SetRange(SysDate."Period Type", SysDate."Period Type"::Date);
        if not IsTermination then
            SysDate.SetRange(SysDate."Period Start", dtDate, LastDate)
        else
            SysDate.SetRange(SysDate."Period Start", FirstDay, dtDate);
        SysDate.SetFilter(SysDate."Period No.", '1..7');
        if SysDate.Find('-') then
            DaysWorked := SysDate.Count;
    end;

    [Scope('Onprem')]
    procedure fnDisplayFrmlValues(EmpCode: Code[30]; intMonth: Integer; intYear: Integer; Formula: Text[50]) curTransAmount: Decimal
    var
        pureformula: Text[50];
    begin
        pureformula := fnPureFormula(EmpCode, intMonth, intYear, Formula);
        curTransAmount := fnFormulaResult(pureformula); //Get the calculated amount
        curTransAmount := PayrollRounding(curTransAmount);
    end;

    [Scope('Onprem')]
    procedure fnUpdateEmployeeTrans(EmpCode: Code[20]; TransCode: Code[20]; Amount: Decimal; Month: Integer; Year: Integer; PayrollPeriod: Date)
    var
        prEmployeeTrans: Record "Payroll Employee Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
    begin
        if PayrollTransactionCode.Get(TransCode) then
            if not PayrollTransactionCode.Statutory then
                if not PayrollTransactionCode."Is Formula" then
                    exit; //Do not update Statutory Transactions
        prEmployeeTrans.Reset;
        prEmployeeTrans.SetRange(prEmployeeTrans."Employee Code", EmpCode);
        prEmployeeTrans.SetRange(prEmployeeTrans."Transaction Code", TransCode);
        prEmployeeTrans.SetRange(prEmployeeTrans."Payroll Period", PayrollPeriod);
        prEmployeeTrans.SetRange(prEmployeeTrans."Period Month", Month);
        prEmployeeTrans.SetRange(prEmployeeTrans."Period Year", Year);
        if prEmployeeTrans.Findfirst() then begin
            prEmployeeTrans.Validate(Amount, Amount);
            prEmployeeTrans.Modify;
        end;
    end;

    [Scope('Onprem')]
    procedure fnGetOpenPeriod() dtOpenPeriod: Date
    var
        "prPayroll Periods": Record "Payroll Periods";
        intMonth: Integer;
        intYear: Integer;
    begin
        "prPayroll Periods".Reset;
        "prPayroll Periods".SetRange("prPayroll Periods".Closed, false);

        if "prPayroll Periods".Find('-') then begin
            dtOpenPeriod := "prPayroll Periods"."Start Date";
            intMonth := Date2DMY(dtOpenPeriod, 2); //GET THE MONTH
            intYear := Date2DMY(dtOpenPeriod, 3);  //GET THE YEAR
        end
        else begin
            Error('There is no open payroll period');
        end
    end;

    [Scope('Onprem')]
    procedure fnGetJournalDet(strEmpCode: Code[20])
    var
        SalaryCard: Record "Payroll Salary Card";
        HREmp: Record Employee;
    begin
        //Get Payroll Posting Accounts
        //IF SalaryCard.GET(strEmpCode) THEN BEGIN
        if HREmp.Get(strEmpCode) then begin
            if PostingGroup.Get(HREmp."Employee Posting Group") then begin
                //Comment This for the Time Being
                PostingGroup.TestField("Salary Account");
                PostingGroup.TestField("Income Tax Account");
                PostingGroup.TestField("Net Salary Payable");
                PostingGroup.TestField("NSSF Employer Account");
                PostingGroup.TestField("Pension Employer Acc");
                PostingGroup.TestField("Gratuity Account");
                PostingGroup.TestField("NSSF Employee");
                PostingGroup.TestField("SHIF Account");
                if NHF_Enabled then
                    PostingGroup.TestField("National Housing Fund");

                GratuityAccount := PostingGroup."Gratuity Account";
                "NHF Account" := PostingGroup."National Housing Fund";
                TaxAccount := PostingGroup."Income Tax Account";
                salariesAcc := PostingGroup."Salary Account";
                PayablesAcc := PostingGroup."Net Salary Payable";
                NSSFEMPyer := PostingGroup."NSSF Employer Account";
                PensionEMPyer := PostingGroup."Pension Employer Acc";
                NSSFEMPyee := PostingGroup."NSSF Employee";
                SHIFEMPyee := PostingGroup."SHIF Account";
            end;
        end;
        //End Get Payroll Posting Accounts
    end;


    [Scope('Onprem')]
    procedure fnUpdateEmployerDeductions(EmpCode: Code[20]; TCode: Code[20]; TGroup: Code[20]; GroupOrder: Integer; SubGroupOrder: Integer; Description: Text[50]; curAmount: Decimal; curBalance: Decimal; Month: Integer; Year: Integer; mMembership: Text[30]; ReferenceNo: Text[30]; dtOpenPeriod: Date; AccountToDebit: Code[20]; AccountToCredit: Code[20]; ShowOnSummary: Boolean)
    var
        prEmployerDeductions: Record "Payroll Employer Transaction";
    begin
        if prEmployerDeductions.Get(EmpCode, TCode, dtOpenPeriod) then
            prEmployerDeductions.Delete;

        if curAmount = 0 then exit;
        prEmployerDeductions.Init;
        prEmployerDeductions."Employee Code" := EmpCode;
        prEmployerDeductions."Transaction Code" := TCode;
        prEmployerDeductions.Validate("Transaction Code");
        if prEmployerDeductions."Transaction Code" = 'NSSF' then
            prEmployerDeductions."Transaction Name" := 'NSSF';
        prEmployerDeductions."Transaction Type" := prEmployerDeductions."Transaction Type"::Deduction;
        prEmployerDeductions.Amount := curAmount;
        prEmployerDeductions."Payroll Period" := dtOpenPeriod;
        prEmployerDeductions."Account To Credit" := AccountToCredit;
        prEmployerDeductions."Account To Debit" := AccountToDebit;
        prEmployerDeductions."Show on Payroll Summary" := ShowOnSummary;
        prEmployerDeductions.Insert;
    end;

    [Scope('Onprem')]
    procedure IanDeletePayrollPeriodTransactions(PayrollPeriodTransaction: Record "Payroll Period Transaction")
    begin
        if PayrollPeriodTransaction.FindSet(true) then
            PayrollPeriodTransaction.DeleteAll;
    end;

    [Scope('Onprem')]
    procedure IanDeleteP9Transactions(PayrolP9Transaction: Record "Payroll Employee P9 Tax Info")
    begin
        if PayrolP9Transaction.FindSet(true) then
            PayrolP9Transaction.DeleteAll;
    end;

    [Scope('Onprem')]
    procedure fnCalcLoanInterest(strEmpCode: Code[20]; strTransCode: Code[20]; InterestRate: Decimal; RecoveryMethod: Option Reducing,"Straight line",Amortized; LoanAmount: Decimal; Balance: Decimal; CurrPeriod: Date) LnInterest: Decimal
    var
        curLoanInt: Decimal;
        intMonth: Integer;
        intYear: Integer;
    begin
        intMonth := Date2DMY(CurrPeriod, 2);
        intYear := Date2DMY(CurrPeriod, 3);

        curLoanInt := 0;
        if InterestRate > 0 then begin
            if RecoveryMethod = RecoveryMethod::"Straight line" then //Straight Line Method [1]
                curLoanInt := (InterestRate / 1200) * LoanAmount;

            if RecoveryMethod = RecoveryMethod::Reducing then //Reducing Balance [0]

                 curLoanInt := (InterestRate / 1200) * Balance;

            if RecoveryMethod = RecoveryMethod::Amortized then //Amortized [2]
                curLoanInt := (InterestRate / 100) * Balance;

        end else
            curLoanInt := 0;

        //Return the Amount
        LnInterest := PayrollRounding(curLoanInt);
    end;


    Procedure EmailPayslips(Payperiod: Record "Payroll Periods")
    var
        Text0002: Label 'This is a system Generated Message. Please Do NOT Reply';
        TempBlob: Codeunit "Temp Blob";
        outStreamReport: OutStream;
        inStreamReport: InStream;
        Emp: Record Employee;
        ConfirmMgmt: Codeunit "Confirm Management";
        PayrollSalaryCard: Record "Payroll Salary Card";
        PayrollLines: Record "Payroll Lines";
        Payslip: Report "Employee Payslip2";
        RecRef: RecordRef;
        CCRecipients: List of [Text];
        BCCRecipients: List of [Text];
        ToRecipients: List of [Text];
        UserSetup: Record "User Setup";
        fref: FieldRef;
        Mail: Codeunit "Email Message";
        Email: Codeunit Email;
        Outs: OutStream;
        DocStream: InStream;
        Subject: Text[250];
        Body: Text;
        Progress: Dialog;
        Counter: Integer;
        Placeholder: Text;
    begin
        Counter := 0;
        Placeholder := '';
        if ConfirmMgmt.GetResponseOrDefault(StrSubstNo('Do you Want to Email Payslips for period %1?', Payperiod."Start Date"), false) then begin
            PayrollLines.Reset();
            PayrollLines.Setfilter("Net Pay", '<>%1', 0);
            PayrollLines.SetRange("Doc No", Payperiod."Start Date");
            if PayrollLines.FindSet() then begin
                Progress.Open('Sending ........', Placeholder);
                repeat
                    if Emp.Get(PayrollLines."Employee No") then begin
                        Placeholder := Format(Counter + 1) + ': ' + Emp.FullName();
                        Progress.Update();
                        Clear(CCRecipients);
                        Clear(BCCRecipients);
                        Clear(ToRecipients);
                        CLEAR(Payslip);
                        ToRecipients.Add(Emp."Company E-Mail");
                        Subject := Format(Payperiod."Start Date", 0, '<Month Text,3> <Year4>') + ' Payslip';
                        Body := 'Dear ' + Emp.FullName() +
                        '<BR>Please Find attached ' + Format(Payperiod."Start Date", 0, '<Month Text,3> <Year4>') + ' payslip';
                        Mail.Create(ToRecipients, Subject, Body, true, CCRecipients, BCCRecipients);
                        Clear(RecRef);
                        TempBlob.CreateOutStream(Outs);
                        //RecRef.GetTable(OvertimeApplication);
                        recRef.Open(Database::Employee);
                        fref := RecRef.field(1);
                        fref.setrange(Emp."No.");
                        Payslip.SETTABLEVIEW(Emp);
                        Payslip.InitPeriod(Payperiod."Start Date");
                        Payslip.SaveAs(Emp."No.", ReportFormat::Pdf, Outs, RecRef);
                        TempBlob.CreateInStream(DocStream);
                        Mail.AddAttachment(StrSubstNo('%1 Payslip.pdf', Format(Payperiod."Start Date", 0, '<Month Text,3> <Year4>')), 'pdf', DocStream);
                        Email.Send(Mail);
                        recRef.Close();
                        //exit;
                    end;
                until PayrollLines.next() = 0;
                Progress.Close;
            end;
        end;
    end;

    procedure GetBracketNSSFI(var TableCode: Code[10]; var BasicPay: Decimal) TableAmount: Decimal
    var
        BracketTable: Record "Bracket Lines";
    begin
        TableAmount := 0;
        BracketTable.Reset();
        BracketTable.SetCurrentKey("Lower Limit");
        BracketTable.SETRANGE(BracketTable."Table Code", TableCode);
        IF BracketTable.FINDSet() THEN BEGIN
            REPEAT
                IF ((BasicPay >= BracketTable."Lower Limit") AND (BasicPay < BracketTable."Upper Limit")) THEN BEGIN
                    if BracketTable.Type = BracketTable.Type::Amount then
                        TableAmount += BracketTable.Amount
                    else
                        TableAmount += (BracketTable.Amount / 100) * BasicPay;
                END ELSE
                    IF (BasicPay >= BracketTable."Upper Limit") THEN BEGIN
                        if BracketTable.Type = BracketTable.Type::Amount then
                            TableAmount += BracketTable.Amount
                        else
                            TableAmount += (BracketTable."Upper Limit" - BracketTable."Lower Limit") * BracketTable.Amount / 100;
                    END;
            UNTIL BracketTable.NEXT = 0;

        END;
        exit(PayrollRounding(TableAmount));
    end;

    procedure GetBracketNSSFII(var TableCode: Code[10]; var BasicPay: Decimal) TableAmount: Decimal
    var
        BracketTable: Record "Bracket Lines";
    begin
        TableAmount := 0;
        BracketTable.Reset();
        BracketTable.SetCurrentKey("Lower Limit");
        BracketTable.SETRANGE(BracketTable."Table Code", TableCode);
        IF BracketTable.FINDSet() THEN BEGIN
            REPEAT
                IF ((BasicPay >= BracketTable."Lower Limit") AND (BasicPay < BracketTable."Upper Limit")) THEN BEGIN
                    if BracketTable.Type = BracketTable.Type::Amount then
                        TableAmount += BracketTable.Amount
                    else
                        TableAmount += (BasicPay - BracketTable."Lower Limit" + 1) * BracketTable.Amount / 100;
                    // IF TableAmount <> BracketTable.Amount THEN
                    //     TableAmount += BracketTable.Amount;
                END ELSE
                    IF (BasicPay >= BracketTable."Upper Limit") THEN BEGIN
                        if BracketTable.Type = BracketTable.Type::Amount then
                            TableAmount += BracketTable.Amount
                        else
                            TableAmount += (BracketTable."Upper Limit" - BracketTable."Lower Limit" + 1) * BracketTable.Amount / 100;
                    END;
            UNTIL BracketTable.NEXT = 0;
        END;
        exit(PayrollRounding(TableAmount))
    end;

    procedure PayrollRounding(var Amount: Decimal) PayrollRounding: Decimal
    var
        HRsetup: Record "Human Resources Setup";
    begin
        HRsetup.Get;
        if HRsetup."Payroll Rounding Precision" = 0 then
            Error('You must specify the rounding precision under HR setup');
        case HRsetup."Payroll Rounding Type" of
            Hrsetup."Payroll Rounding Type"::Nearest:
                PayrollRounding := ROUND(Amount, HRsetup."Payroll Rounding Precision", '=');
            Hrsetup."Payroll Rounding Type"::Up:
                PayrollRounding := ROUND(Amount, HRsetup."Payroll Rounding Precision", '>');
            Hrsetup."Payroll Rounding Type"::Down:
                PayrollRounding := ROUND(Amount, HRsetup."Payroll Rounding Precision", '<');
        end;
        exit(PayrollRounding);
    end;


    Procedure ProcessStatutoryDeductions(PayPeriod: Date; EmpNo: Code[20])
    var
        Emp: Record Employee;
        PayrollSalaryCard: Record "Payroll Salary Card";
        payrollTransactionCodes: Record "Payroll Transaction Code";
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollEmployeeTransactionb: Record "Payroll Employee Transaction";
        PayrollEmployerTransaction: Record "Payroll Employer Transaction";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollPeriods: Record "Payroll Periods";
        BracketTable: Record "Bracket Table";
        BracketBaseAmount: Decimal;
        GPAY: Decimal;
        REGPAY: Decimal;
        BPAY: Decimal;
        TAXABLEPAY: Decimal;
        intMonth: Integer;
        intYear: Integer;
        JournalPostingType: Option " ","G/L Account",Customer,Vendor;
        JournalAcc: Code[20];
        Customer: Record Customer;
        JournalPostAs: Option " ",Debit,Credit;
    begin
        intMonth := Date2DMY(PayPeriod, 2);
        intYear := Date2DMY(PayPeriod, 3);
        GPAY := 0;
        REGPAY := 0;
        BPAY := 0;
        TAXABLEPAY := 0;
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
        PayrollPeriodTransaction.SetRange("Employee Code", EmpNo);
        PayrollPeriodTransaction.SetFilter("Transaction Code", 'GPAY|REGPAY|BPAY|TXBP');
        if PayrollPeriodTransaction.FindSet() then begin
            repeat
                case
                    PayrollPeriodTransaction."Transaction Code" of
                    'GPAY':
                        begin
                            GPAY += PayrollPeriodTransaction.Amount;
                        end;
                    'REGPAY':
                        begin
                            REGPAY += PayrollPeriodTransaction.Amount;
                        end;
                    'BPAY':
                        begin
                            BPAY += PayrollPeriodTransaction.Amount;
                        end;
                    'TXBP':
                        begin
                            TAXABLEPAY += PayrollPeriodTransaction.Amount;
                        end;
                end;
            until PayrollPeriodTransaction.Next = 0;
        end;
        Emp.Reset();
        Emp.SetRange("No.", EmpNo);
        Emp.SetRange("Pay Period Filter", PayPeriod);
        Emp.findfirst();
        // IF Emp."Type of Employee" = Emp."Type of Employee"::Seconded THEN begin
        // exit;
        // end;
        Emp.CalcFields("Basic Pay", "Gross Pay", "Taxable Pay", "Regular Pay");
        payrollTransactionCodes.Reset();
        PayrollTransactionCodes.SetRange(Statutory, true);
        IF Emp."Type of Employee" = Emp."Type of Employee"::Seconded THEN
            PayrollTransactionCodes.SetRange("Applies To Secondary Employee", true);
        PayrollTransactionCodes.SetRange("Transaction Type", PayrollTransactionCodes."Transaction Type"::Deduction);
        if PayrollTransactionCodes.FindSet() then begin
            repeat
                PayrollEmployeeTransaction.Reset();
                PayrollEmployeeTransaction.SetRange("Employee Code", EmpNo);
                PayrollEmployeeTransaction.SetRange("Transaction Code", PayrollTransactionCodes."Transaction Code");
                PayrollEmployeeTransaction.SetRange("Period Month", Date2DMY(PayPeriod, 2));
                PayrollEmployeeTransaction.SetRange("Period Year", Date2DMY(PayPeriod, 3));
                PayrollEmployeeTransaction.SetRange("Payroll Period", PayPeriod);
                if PayrollEmployeeTransaction.FindFirst() then begin
                    Case PayrollTransactionCodes."Calculation Method" of
                        PayrollTransactionCodes."Calculation Method"::"Flat Amount":
                            begin
                                PayrollEmployeeTransaction.Validate("Amount", PayrollTransactionCodes.Amount);
                            end;
                        PayrollTransactionCodes."Calculation Method"::"% of Basic Pay":
                            begin
                                PayrollEmployeeTransaction.Validate("Amount", (PayrollTransactionCodes.Amount / 100) * BPAY);
                            end;
                        PayrollTransactionCodes."Calculation Method"::"% of Gross Pay":
                            begin
                                PayrollEmployeeTransaction.Validate("Amount", (PayrollTransactionCodes.Amount / 100) * GPAY);
                            end;
                        PayrollTransactionCodes."Calculation Method"::"% of Taxable Pay":
                            begin
                                PayrollEmployeeTransaction.Validate("Amount", (PayrollTransactionCodes.Amount / 100) * TAXABLEPAY);
                            end;
                        PayrollTransactionCodes."Calculation Method"::"% of Regular Pay":
                            begin
                                PayrollEmployeeTransaction.Validate("Amount", (PayrollTransactionCodes.Amount / 100) * REGPAY);
                            end;
                        PayrollTransactionCodes."Calculation Method"::Formula:
                            begin
                                PayrollEmployeeTransaction.Validate("Amount", fnFormulaResult(PayrollTransactionCodes.Formula));
                            end;
                        PayrollTransactionCodes."Calculation Method"::"Bracket Table":
                            begin
                                BracketBaseAmount := 0;
                                PayrollTransactionCodes.TestField("Bracket Table");
                                BracketTable.Get(PayrollTransactionCodes."Bracket Table");
                                case BracketTable.Base of
                                    BracketTable.Base::"Basic Pay":
                                        begin
                                            BracketBaseAmount := BPAY;
                                        end;
                                    BracketTable.Base::"Gross Pay":
                                        begin
                                            BracketBaseAmount := GPAY;
                                        end;
                                    BracketTable.Base::"Taxable Pay":
                                        begin
                                            BracketBaseAmount := TAXABLEPAY;
                                        end;
                                    BracketTable.Base::"Regular Pay":
                                        begin
                                            BracketBaseAmount := REGPAY;
                                        end;
                                end;
                                PayrollEmployeeTransaction.Validate("Amount", GetBracketTable(PayrollTransactionCodes."Bracket Table", BracketBaseAmount));
                            end;
                    end;
                    Case PayrollTransactionCodes."Transaction Type" of
                        PayrollTransactionCodes."Transaction Type"::Deduction:
                            begin
                                PayrollEmployeeTransaction.Amount := PayrollRounding(PayrollEmployeeTransaction.Amount);
                                if PayrollTransactionCodes."Include Employer Deduction" or PayrollTransactionCodes."Employer Deduction" then
                                    PayrollEmployeeTransaction.Validate("Employer Amount", PayrollEmployeeTransaction.Amount);
                                PayrollEmployeeTransaction.Modify();
                                fnUpdatePeriodTrans(EmpNo, PayrollEmployeeTransaction."Transaction Code", 'STATUTORIES', 7, 1, PayrollEmployeeTransaction."Transaction Name", PayrollEmployeeTransaction.Amount, 0, intMonth, intYear, '', '', PayPeriod, '',
                                '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", PayrollTransactionCodes."Transaction Type"::Deduction, true, PayrollTransactionCodes."P10 Transaction Type");
                            end;
                        PayrollTransactionCodes."Transaction Type"::"Company Deduction":
                            begin
                                //PayrollEmployeeTransaction.Amount := PayrollRounding(PayrollEmployeeTransaction.Amount)*-1;
                                PayrollEmployeeTransaction.Validate("Employer Amount", PayrollEmployeeTransaction.Amount);
                                PayrollEmployeeTransaction.Modify();
                                fnUpdatePeriodTrans(EmpNo, PayrollEmployeeTransaction."Transaction Code", 'STATUTORIES', 7, 1, PayrollEmployeeTransaction."Transaction Name", PayrollEmployeeTransaction.Amount, 0, intMonth, intYear, '', '', PayPeriod, '',
                                '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", PayrollTransactionCodes."Transaction Type"::Deduction, true, PayrollTransactionCodes."P10 Transaction Type");
                            end;
                    end;
                end else begin
                    PayrollEmployeeTransactionb.Init();
                    PayrollEmployeeTransactionb.Validate("Employee Code", EmpNo);
                    PayrollEmployeeTransactionb.Validate("Transaction Code", PayrollTransactionCodes."Transaction Code");
                    PayrollEmployeeTransactionb.Validate("Payroll Period", PayPeriod);
                    case payrollTransactionCodes."Calculation Method" of
                        payrollTransactionCodes."Calculation Method"::"Flat Amount":
                            begin
                                PayrollEmployeeTransactionb.Validate(Amount, PayrollTransactionCodes.Amount);
                            end;
                        PayrollTransactionCodes."Calculation Method"::"% of Basic pay":
                            begin
                                PayrollEmployeeTransactionb.Validate(Amount, (PayrollTransactionCodes.Amount / 100) * BPAY);
                            end;
                        PayrollTransactionCodes."Calculation Method"::"% of Gross Pay":
                            begin
                                PayrollEmployeeTransactionb.Validate(Amount, (PayrollTransactionCodes.Amount / 100) * GPAY);
                            end;
                        PayrollTransactionCodes."Calculation Method"::"% of Taxable Pay":
                            begin
                                PayrollEmployeeTransactionb.Validate(Amount, (PayrollTransactionCodes.Amount / 100) * TAXABLEPAY);
                            end;
                        PayrollTransactionCodes."Calculation Method"::"% of Regular Pay":
                            begin
                                PayrollEmployeeTransactionb.Validate(Amount, (PayrollTransactionCodes.Amount / 100) * REGPAY);
                            end;
                        PayrollTransactionCodes."Calculation Method"::Formula:
                            begin
                                PayrollEmployeeTransactionb.Validate(Amount, fnFormulaResult(PayrollTransactionCodes.Formula));
                            end;
                        PayrollTransactionCodes."Calculation Method"::"Bracket Table":
                            begin
                                BracketBaseAmount := 0;
                                PayrollTransactionCodes.TestField("Bracket Table");
                                BracketTable.Get(PayrollTransactionCodes."Bracket Table");
                                case BracketTable.Base of
                                    BracketTable.Base::"Basic Pay":
                                        begin
                                            BracketBaseAmount := BPAY;
                                        end;
                                    BracketTable.Base::"Gross Pay":
                                        begin
                                            BracketBaseAmount := GPAY;
                                        end;
                                    BracketTable.Base::"Taxable Pay":
                                        begin
                                            BracketBaseAmount := TAXABLEPAY;
                                        end;
                                    BracketTable.Base::"Regular Pay":
                                        begin
                                            BracketBaseAmount := REGPAY;
                                        end;
                                end;
                                PayrollEmployeeTransactionb.Validate(Amount, GetBracketTable(PayrollTransactionCodes."Bracket Table", BracketBaseAmount));
                            end;

                    end;
                    Case PayrollTransactionCodes."Transaction Type" of
                        PayrollTransactionCodes."Transaction Type"::Deduction:
                            begin
                                PayrollEmployeeTransactionb.Amount := PayrollRounding(PayrollEmployeeTransactionb.Amount) * -1;
                                if PayrollTransactionCodes."Include Employer Deduction" or PayrollTransactionCodes."Employer Deduction" then
                                    PayrollEmployeeTransactionb.Validate("Employer Amount", PayrollEmployeeTransactionb.Amount);
                            end;
                        PayrollTransactionCodes."Transaction Type"::"Company Deduction":
                            begin
                                //PayrollEmployeeTransactionb.Amount := PayrollRounding(PayrollEmployeeTransactionb.Amount)*-1;
                                PayrollEmployeeTransactionb.Validate("Employer Amount", PayrollEmployeeTransactionb.Amount);
                            end;
                    end;
                    PayrollEmployeeTransactionb.Amount := PayrollRounding(PayrollEmployeeTransactionb.Amount) * -1;
                    PayrollEmployeeTransactionb.Insert();
                    fnUpdatePeriodTrans(EmpNo, PayrollEmployeeTransactionb."Transaction Code", 'STATUTORIES', 7, 1, PayrollEmployeeTransactionb."Transaction Name", PayrollEmployeeTransactionb.Amount, 0, intMonth, intYear, '', '', PayPeriod, '',
                        '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", PayrollTransactionCodes."Transaction Type"::Deduction, true, PayrollTransactionCodes."P10 Transaction Type");
                end;
            until PayrollTransactionCodes.Next() = 0;
        end;
    end;

    Procedure GetTaxablePay(PayPeriod: Date; EmpNo: Code[20]) TaxableAmount: Decimal
    var
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollSalaryCard: Record "Payroll Salary Card";
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollEmployeeTransactionb: Record "Payroll Employee Transaction";
        PayrollPeriods: Record "Payroll Periods";
        PayrollTransactionCodes: Record "Payroll Transaction Code";
        Earnings: Record "Payroll Transaction Code";
        Deductions: Record "Payroll Transaction Code";
        BracketTable: Record "Bracket Table";
        BracketBaseAmount: Decimal;
        TaxableEarnings: Decimal;
        NonTaxableDeductions: Decimal;
    begin
        TaxableEarnings := 0;
        NonTaxableDeductions := 0;
        Earnings.Reset();
        Earnings.SetRange("Transaction Type", Earnings."Transaction Type"::Income);
        Earnings.SetRange(taxable, true);
        if Earnings.FindSet() then begin
            repeat
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
                PayrollPeriodTransaction.SetRange("Employee Code", EmpNo);
                PayrollPeriodTransaction.SetRange("Transaction Code", Earnings."Transaction Code");
                if PayrollPeriodTransaction.FindFirst() then begin
                    TaxableEarnings := TaxableEarnings + PayrollPeriodTransaction.Amount;
                end;
            until Earnings.Next() = 0;
        end;
        TaxableEarnings += GetTaxableBasicPay(PayPeriod, EmpNo);
        Deductions.Reset();
        Deductions.SetRange("Transaction Type", Deductions."Transaction Type"::Deduction);
        Deductions.SetRange("Reduces Taxable Pay", true);
        if Deductions.FindSet() then begin
            repeat
                PayrollPeriodTransaction.Reset();
                PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
                PayrollPeriodTransaction.SetRange("Employee Code", EmpNo);
                PayrollPeriodTransaction.SetRange("Transaction Code", Deductions."Transaction Code");
                if PayrollPeriodTransaction.FindFirst() then begin
                    NonTaxableDeductions := NonTaxableDeductions + abs(PayrollPeriodTransaction.Amount);
                end;
            until Deductions.Next() = 0;
        end;
        TaxableAmount := TaxableEarnings - NonTaxableDeductions;
    end;

    Procedure GetTaxableBasicPay(PayPeriod: Date; EmpNo: Code[20]) TaxableAmount: Decimal
    var
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
    begin
        TaxableAmount := 0;
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
        PayrollPeriodTransaction.SetRange("Employee Code", EmpNo);
        PayrollPeriodTransaction.SetRange("Transaction Code", 'BPAY');
        if PayrollPeriodTransaction.FindFirst() then begin
            TaxableAmount := TaxableAmount + PayrollPeriodTransaction.Amount;
        end;
    end;

    Procedure GetBracketTable(TableCode: Code[10]; BaseAmount: Decimal) TableAmount: Decimal
    var
        BracketTable: Record "Bracket Lines";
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
        exit(PayrollRounding(TableAmount))
    end;


    local Procedure ProcessEmployeeOvertime(EmpNo: Code[20]; PayrollPeriod: Date)
    var
        prEmployeeTransactions: Record "Payroll Employee Transaction";
        HumanResourceSetup: Record "Payroll Vital Setup";
        OvertimeCode: Code[30];
        OvertimeWorth: Decimal;
        Emp: Record Employee;
    begin
        Emp.Get(EmpNo);
        HumanResourceSetup.Get();
        HumanResourceSetup.TestField("Overtime Payroll Code");
        OvertimeCode := HumanResourceSetup."Overtime Payroll Code";
        OvertimeWorth := 0;
        OvertimeWorth := ProcessOvertime(EmpNo, PayrollPeriod);
        if OvertimeWorth = 0 then
            exit;
        prEmployeeTransactions.Reset();
        prEmployeeTransactions.SetRange("Employee Code", EmpNo);
        prEmployeeTransactions.SetRange("Payroll Period", PayrollPeriod);
        prEmployeeTransactions.SetRange("Transaction Code", OvertimeCode);
        if prEmployeeTransactions.FindSet() then begin
            prEmployeeTransactions.Validate("Amount", OvertimeWorth);
            prEmployeeTransactions.Modify();
        end else begin
            prEmployeeTransactions.Init();
            prEmployeeTransactions.Validate("Employee Code", EmpNo);
            prEmployeeTransactions.Validate("Transaction Code", OvertimeCode);
            prEmployeeTransactions.Validate("Amount", OvertimeWorth);
            prEmployeeTransactions.Validate("Payroll Period", PayrollPeriod);
            prEmployeeTransactions.Insert();
        end;
    end;

    procedure ProcessOvertime(EmpNo: Code[20]; PayrollPeriod: Date) OvertimeWorth: Decimal
    var
        Overtimelines: Record "Overtime Lines";
        Overtime: Record "Employee Overtime Application";
        Emp: Record "Employee";
        OvertimeMatrix: Record "Overtime Matrix";
        OvertimeFactor: Decimal;
        Factory: Codeunit IanSoftFactory;
        WorkingDays: Decimal;
        DailyPay: Decimal;
        HourlyPay: Decimal;
        HumanResourceSetup: Record "Human Resources Setup";
        WorkingHours: Decimal;
    begin
        OvertimeWorth := 0;
        WorkingHours := 0;
        WorkingDays := 0;
        DailyPay := 0;
        HourlyPay := 0;
        HumanResourceSetup.Get();
        HumanResourceSetup.TestField("Working Hours in a Day");
        WorkingHours := HumanResourceSetup."Working Hours in a Day";
        Overtime.Reset();
        Overtime.SetRange("Employee No", EmpNo);
        Overtime.SetRange(Status, Overtime.Status::Approved);
        if Overtime.FindSet() then begin
            WorkingDays := GetActualDaysWorkedinMonth(PayrollPeriod, EmpNo);
            DailyPay := GetEmployeeBasicPay(EmpNo) / WorkingDays;
            HourlyPay := DailyPay / WorkingHours;
            repeat
                Overtime.CalcFields("Pending Payment");
                if Overtime."Pending Payment" then begin
                    Overtimelines.Reset();
                    Overtimelines.SetRange("Application No", Overtime."No.");
                    Overtimelines.SetRange(Paid, false);
                    if Overtimelines.FindSet() then begin
                        repeat
                            OvertimeFactor := 0;
                            if Factory.IsNonWorkingDay(Overtimelines.Date, false, false, false) then begin
                                OvertimeMatrix.Reset();
                                OvertimeMatrix.SetRange("Non-Working Day", true);
                                OvertimeMatrix.FindFirst();
                                OvertimeFactor := OvertimeMatrix."Overtime Factor";
                            end else begin
                                OvertimeMatrix.Reset();
                                OvertimeMatrix.SetRange("Non-Working Day", false);
                                OvertimeMatrix.FindFirst();
                                OvertimeFactor := OvertimeMatrix."Overtime Factor";
                            end;
                            OvertimeWorth := OvertimeWorth + ((Overtimelines."Hours Worked" * HourlyPay) * OvertimeFactor);
                            Overtimelines.Validate("Paid", true);
                            Overtimelines.Modify();
                        until Overtimelines.Next() = 0;
                    end;
                end;
            until Overtime.Next() = 0;
        end;

    end;

    Procedure GetEmployeeBasicPay(EmpNo: Code[20]) BasicSalary: Decimal;
    var
        PayrollsalCard: Record "Payroll Salary Card";
    begin
        BasicSalary := 0;
        PayrollsalCard.Reset;
        PayrollsalCard.SetRange("Employee Code", EmpNo);
        if PayrollsalCard.FindLast() then begin
            BasicSalary := PayrollsalCard."Basic Pay";
        end;
    end;

    Procedure GetActualDaysWorkedinMonth(PayPeriod: Date; EmpCode: Code[20]) DaysWorked: Integer
    var
        EmpLeaveApp: Record "Leave Application";
        MonthStartDate: Date;
        MonthEndDate: Date;
        LeaveDaysinMonth: Decimal;
        DaysinMonth: Integer;
        StartDate: Date;
        EndDate: Date;
        nonworkingDays: Decimal;
        Factory: Codeunit IanSoftFactory;
        LeaveDays: Decimal;
        DaysBeforeJoining: Integer;
        DaysAfterTermination: Integer;
        Emp: Record Employee;
    begin
        DaysBeforeJoining := 0;
        DaysAfterTermination := 0;
        DaysinMonth := 0;
        LeaveDays := 0;
        LeaveDaysinMonth := 0;
        //Remove Leave Days and check if terminated
        MonthStartDate := CalcDate('<-CM>', PayPeriod);
        MonthEndDate := CalcDate('<CM>', PayPeriod);
        DaysinMonth := (MonthEndDate - MonthStartDate) + 1;
        Emp.Get(EmpCode);
        if Emp."Termination Date" <> 0D then begin
            if Emp."Termination Date" < MonthStartDate then
                exit(0);
            if Emp."Termination Date" < MonthEndDate then
                MonthEndDate := Emp."Termination Date";
            DaysWorked := DaysWorked - (DaysBeforeJoining + DaysAfterTermination);
        end;
        if Emp."Employment Date" <> 0D then begin
            if Emp."Employment Date" > MonthStartDate then
                MonthStartDate := Emp."Employment Date";
            if Emp."Employment Date" > MonthEndDate then
                exit(0);
        end;
        EmpLeaveApp.Reset();
        EmpLeaveApp.SetRange("Employee No", EmpCode);
        EmpLeaveApp.SetFilter("End Date", '>=%1', MonthStartDate);
        EmpLeaveApp.SetRange(Status, EmpLeaveApp.Status::Approved);
        //EmpLeaveApp.SetRange(Post, true);
        if EmpLeaveApp.FindSet() then begin
            repeat
                if EmpLeaveApp."Start Date" < MonthStartDate then
                    StartDate := MonthStartDate
                else
                    StartDate := EmpLeaveApp."Start Date";
                if EmpLeaveApp."End Date" > MonthEndDate then
                    EndDate := MonthEndDate
                else
                    EndDate := EmpLeaveApp."End Date";
                LeaveDaysinMonth := (EndDate - StartDate) + 1;
                LeaveDaysinMonth := LeaveDaysinMonth - Factory.BaseCalendarRemoveNonWorkingDays(StartDate, EndDate, false, false, false);
                LeaveDays += LeaveDaysinMonth;
            until EmpLeaveApp.Next() = 0;
        end;
        nonworkingDays := Factory.BaseCalendarRemoveNonWorkingDays(MonthStartDate, MonthEndDate, false, false, false);
        DaysWorked := DaysinMonth - (LeaveDays + nonworkingDays);


        exit(DaysWorked);
    end;

    Procedure GetEmployeeAmountFromGrade(EmpNo: Code[20]; TransCode: Code[20]; PayPeriod: Date) Amount: Decimal
    var
        IncomeDeductionConfiguration: Record "Income/Deduction Configuration";
        Emp: Record Employee;
        EndMonth: Date;
    begin
        EndMonth := 0D;
        EndMonth := CalcDate('<CM>', PayPeriod);
        Emp.Get(EmpNo);
        IncomeDeductionConfiguration.Reset();
        IncomeDeductionConfiguration.SetRange(Scale, Emp.Grade);
        // if Pointer <> '' then
        //     IncomeDeductionConfiguration.SetRange(Step, Pointer);
        IncomeDeductionConfiguration.SetRange("Transaction Code", TransCode);
        IncomeDeductionConfiguration.SetRange("Employee Posting group", Emp."Employee Posting Group");
        if IncomeDeductionConfiguration.FindFirst() then begin
            Amount := IncomeDeductionConfiguration.Amount;
        end else
            Amount := 0;
        if Emp."Termination Date" <> 0D then begin
            IF (Date2DMY(PayPeriod, 2) = Date2DMY(Emp."Termination Date", 2)) and (Date2DMY(PayPeriod, 3) = Date2DMY(Emp."Termination Date", 3)) then
                Amount := ProratePay(PayPeriod, Amount, Payperiod, Emp."Termination Date");
        end;
        if Emp."Employment Date" <> 0D then begin
            IF (Date2DMY(PayPeriod, 2) = Date2DMY(Emp."Employment Date", 2)) and (Date2DMY(PayPeriod, 3) = Date2DMY(Emp."Employment Date", 3)) then
                Amount := ProratePay(PayPeriod, Amount, Emp."Employment Date", EndMonth);
        end;
    end;

    Procedure ChangeEmployeePointer(Rec: Record Employee; xRec: Record Employee)
    var
        EmployeePayrollScales: Record "Employee Payroll Scales";
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollSalaryCard: Record "Payroll Salary Card";
        IncomeDeductionConfiguration: Record "Income/Deduction Configuration";
        SalaryScalePointers: Record "Salary Scale Pointers";
    begin


        if (Rec.Pointer = '') and (xRec.Pointer <> '') then begin
            if PayrollSalaryCard.Get(Rec."No.") then begin
                PayrollSalaryCard."Basic Pay" := 0;
                PayrollSalaryCard."Pays SHIF" := false;
                PayrollSalaryCard."Pays NSSF" := false;
                PayrollSalaryCard."Pays PAYE" := false;
                PayrollSalaryCard.Modify(true);
            end;

            PayrollEmployeeTransaction.Reset();
            PayrollEmployeeTransaction.SetRange("Employee Code", Rec."No.");
            //    IF PayrollEmployeeTransaction.FINDSET THEN
            //      PayrollEmployeeTransaction.DELETEALL;
        end;

        if (Rec.Pointer <> xRec.Pointer) then begin
            if PayrollSalaryCard.Get(Rec."No.") then begin
                PayrollSalaryCard."Basic Pay" := 0;
                PayrollSalaryCard."Pays SHIF" := false;
                PayrollSalaryCard."Pays NSSF" := false;
                PayrollSalaryCard."Pays PAYE" := false;
                PayrollSalaryCard.Modify(true);
            end;


            IncomeDeductionConfiguration.Reset();
            IncomeDeductionConfiguration.SetRange(Scale, Rec.Grade);
            IncomeDeductionConfiguration.SetRange(Step, Rec.Pointer);
            if IncomeDeductionConfiguration.FindSet then begin
                repeat
                    PayrollEmployeeTransaction.Reset();
                    PayrollEmployeeTransaction.SetRange("Employee Code", Rec."No.");
                    PayrollEmployeeTransaction.SetRange("Transaction Code", IncomeDeductionConfiguration."Transaction Code");
                //IF PayrollEmployeeTransaction.FIND('-') THEN
                //PayrollEmployeeTransaction.DELETEALL;
                until IncomeDeductionConfiguration.Next = 0;
            end;

        end;


        if SalaryScalePointers.Get(Rec.Grade, Rec.Pointer, Rec."Employee Posting Group") then begin
            if PayrollSalaryCard.Get(Rec."No.") then begin
                PayrollSalaryCard."Basic Pay" := SalaryScalePointers."Basic Pay";
                if not Rec.Disabled then begin
                    PayrollSalaryCard."Pays SHIF" := true;
                    PayrollSalaryCard."Pays NSSF" := true;
                    PayrollSalaryCard."Pays PAYE" := true;
                end;
                PayrollSalaryCard.Modify(true);
            end;
            if not PayrollSalaryCard.Get(Rec."No.") then begin
                PayrollSalaryCard.Init;
                PayrollSalaryCard.Validate("Employee Code", Rec."No.");
                if not Rec.Disabled then begin
                    PayrollSalaryCard."Pays SHIF" := true;
                    PayrollSalaryCard."Pays NSSF" := true;
                    PayrollSalaryCard."Pays PAYE" := true;
                end;
                PayrollSalaryCard."Basic Pay" := SalaryScalePointers."Basic Pay";
                PayrollSalaryCard.Insert(true);
            end;
            IncomeDeductionConfiguration.Reset();
            IncomeDeductionConfiguration.SetRange(Scale, Rec.Grade);
            IncomeDeductionConfiguration.SetRange(Step, Rec.Pointer);
            if IncomeDeductionConfiguration.FindSet then begin
                repeat
                    PayrollEmployeeTransaction.Init;
                    PayrollEmployeeTransaction."Employee Code" := Rec."No.";
                    PayrollEmployeeTransaction.Validate("Employee Code");
                    PayrollEmployeeTransaction."Transaction Code" := IncomeDeductionConfiguration."Transaction Code";
                    PayrollEmployeeTransaction.Validate("Transaction Code");
                    PayrollEmployeeTransaction.Validate(Amount, IncomeDeductionConfiguration.Amount);
                    PayrollEmployeeTransaction.Insert(true);
                until IncomeDeductionConfiguration.Next = 0;
            end;
        end;

        Rec."Payroll Grade" := Rec.Grade + '.' + Rec.Pointer;
        Rec."Payroll Scale" := Rec.Grade + '.' + Rec.Pointer;
        Rec.modify();
    end;

    Procedure ProrateOnSickLeave(EmpNo: Code[20]; PayrollPeriod: Date; TransCode: Code[20]; AllowanceAmount: Decimal): Decimal
    var
        LeaveLedgerEntries: Record "Leave Ledger Entries";
        LeaveType: Record "Leave Types";
        HrLeaveJournalManagement: Codeunit "HR Leave Jnl Management";
        LeaveGeneralSetup: Record "Leave Setup";
        SickLeaveBalance: Decimal;
    begin
        LeaveGeneralSetup.Get();
        LeaveLedgerEntries.Reset();
        LeaveLedgerEntries.SetRange("Employee No.", EmpNo);
        LeaveLedgerEntries.SetRange("Leave Type", HrLeaveJournalManagement.GetSickLeave());
        // LeaveLedgerEntries.SetRange(leav);
    end;


    local Procedure ProcessInterest(PayrollEmployeeTransaction: Record "Payroll Employee Transaction")
    var
        PayrollTransactionCodes: Record "Payroll Transaction Code";
        PayrollEmployeeTransactionb: Record "Payroll Employee Transaction";
        PayrollEmployeeTransactionc: Record "Payroll Employee Transaction";
        lvPayrollTransactionCode: Record "Payroll Transaction Code";
    begin
        PayrollTransactionCodes.Reset();
        PayrollTransactionCodes.SetRange("Transaction Code", PayrollEmployeeTransaction."Transaction Code");
        PayrollTransactionCodes.SetRange("Transaction Type", PayrollTransactionCodes."Transaction Type"::Deduction);
        PayrollTransactionCodes.SetRange("Sacco Interest", false);
        if PayrollTransactionCodes.FindFirst() then begin
            ///PayrollEmployeeTransaction.Validate("Transaction Code");
            PayrollEmployeeTransaction."Interest Amount" := PayrollEmployeeTransaction.Balance * (PayrollTransactionCodes."Interest Percentage" / 100);
            IF PayrollEmployeeTransaction."Exempt from Interest" then
                PayrollEmployeeTransaction."Interest Amount" := 0;
            PayrollEmployeeTransaction.Modify();
            PayrollEmployeeTransactionb.Reset();
            PayrollEmployeeTransactionb.SetRange("Employee Code", PayrollEmployeeTransaction."Employee Code");
            PayrollEmployeeTransactionb.SetRange("Payroll Period", PayrollEmployeeTransaction."Payroll Period");
            PayrollEmployeeTransactionb.SetRange("Transaction Code", PayrollTransactionCodes."Interest Code");
            if PayrollEmployeeTransactionb.FindFirst() then begin
                PayrollEmployeeTransactionb.Validate("Amount", payrollRounding(PayrollEmployeeTransaction."Interest Amount"));
                PayrollEmployeeTransactionb.Modify();
            end else begin
                if PayrollEmployeeTransaction."Interest Amount" <= 0 then
                    exit;

                lvPayrollTransactionCode.Reset();
                lvPayrollTransactionCode.SetRange("Transaction Code", PayrollTransactionCodes."Interest Code");
                lvPayrollTransactionCode.SetRange("Sacco Interest", true);
                if not lvPayrollTransactionCode.FindFirst() then begin
                    PayrollEmployeeTransactionC.Init();
                    PayrollEmployeeTransactionC.Validate("Employee Code", PayrollEmployeeTransaction."Employee Code");
                    PayrollEmployeeTransactionC.Validate("Payroll Period", PayrollEmployeeTransaction."Payroll Period");
                    PayrollEmployeeTransactionC.Validate("Transaction Code", PayrollTransactionCodes."Interest Code");
                    PayrollEmployeeTransactionC.Validate("Amount", PayrollRounding(PayrollEmployeeTransaction."Interest Amount"));
                    PayrollEmployeeTransactionC.Insert(true);
                end;
            end;
        end;
    end;


    Procedure EffectNewEmploymentTerms(PayPeriod: Date; EmpNo: Code[20])
    var
        EmployeeChangeRequest: Record "Employee Change Request";
        EmployeeChangeRequestb: Record "Employee Change Request";
        PayrollScale: Record "Employee Payroll Scales";
        ScaleSteps: Record "Salary Scale Pointers";
        IncomeDeductionConfiguration: Record "Income/Deduction Configuration";
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        Emp: Record Employee;
        PrevBasic: Decimal;
        NewBasic: Decimal;
        EndMonth: Date;
        EffectiveDate: Date;
        BasicPay: Decimal;
        PrevTransAmount: Decimal;
        CurrTransAmount: Decimal;
        TransAmount: Decimal;
        Earnings: Record "Payroll Transaction Code";
        NewBasicProrated: Decimal;
        PrevBasicProrated: Decimal;
    begin
        EndMonth := CalcDate('<CM>', PayPeriod);
        EmployeeChangeRequest.Reset();
        EmployeeChangeRequest.SetCurrentKey("Effective Date");
        EmployeeChangeRequest.SetAscending("Effective Date", false);
        EmployeeChangeRequest.SetRange("Nature of Change", EmployeeChangeRequest."Nature of Change"::"Employment Terms");
        EmployeeChangeRequest.SetRange("Employee No", EmpNo);
        EmployeeChangeRequest.SetRange("Approval Status", EmployeeChangeRequest."Approval Status"::Approved);
        if EmployeeChangeRequest.Findlast then begin
            EffectiveDate := EmployeeChangeRequest."Effective Date";
            Emp.Get(EmployeeChangeRequest."Employee No");
            //Effect Basic Pay
            PrevBasic := GetBasicSalary(EmployeeChangeRequest."Current Grade", EmployeeChangeRequest."Current Step", Emp."Employee Posting Group");
            NewBasic := GetBasicSalary(EmployeeChangeRequest."New Grade", EmployeeChangeRequest."New Step", Emp."Employee Posting Group");
            //Prorate Current & previous Basic
            //BasicPay := ProratePay(PayPeriod, NewBasic, EffectiveDate, EndMonth) + ProratePay(PayPeriod, PrevBasic, PayPeriod, EffectiveDate);
            NewBasicProrated := ProratePay(PayPeriod, NewBasic, EffectiveDate, EndMonth);
            PrevBasicProrated := ProratePay(PayPeriod, PrevBasic, PayPeriod, EffectiveDate);
            BasicPay := NewBasicProrated + PrevBasicProrated;
            PayrollPeriodTransaction.Reset();
            PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
            PayrollPeriodTransaction.SetRange("Employee Code", EmpNo);
            PayrollPeriodTransaction.SetRange("Transaction Code", 'BPAY');
            if PayrollPeriodTransaction.FindFirst() then begin
                PayrollPeriodTransaction.Validate(Amount, BasicPay);
                PayrollPeriodTransaction.Modify();
            end else begin
                PayrollPeriodTransaction.Init();
                PayrollPeriodTransaction.Validate("Employee Code", EmpNo);
                PayrollPeriodTransaction.Validate("Transaction Code", 'BPAY');
                PayrollPeriodTransaction.Validate("Transaction Name", 'Basic Pay');
                PayrollPeriodTransaction.Validate(Amount, BasicPay);
                PayrollPeriodTransaction.Validate("Payroll Period", PayPeriod);
                PayrollPeriodTransaction.Insert(true);
            end;

            PayrollEmployeeTransaction.Reset();
            PayrollEmployeeTransaction.SetRange("Employee Code", EmpNo);
            PayrollEmployeeTransaction.SetRange("Payroll Period", PayPeriod);
            if PayrollEmployeeTransaction.FindSet() then begin
                repeat
                    CurrTransAmount := 0;
                    PrevTransAmount := 0;
                    Earnings.Reset();
                    Earnings.SetRange("Transaction Code", PayrollEmployeeTransaction."Transaction Code");
                    Earnings.SetRange("Transaction Type", Earnings."Transaction Type"::Income);
                    if Earnings.FindFirst() then begin
                        IncomeDeductionConfiguration.Reset();
                        IncomeDeductionConfiguration.SetRange(Scale, EmployeeChangeRequest."New Grade");
                        IncomeDeductionConfiguration.SetRange("Employee Posting Group", Emp."Employee Posting Group");
                        IncomeDeductionConfiguration.SetRange("Transaction Code", PayrollEmployeeTransaction."Transaction Code");
                        if IncomeDeductionConfiguration.FindFirst() then begin
                            CurrTransAmount := IncomeDeductionConfiguration.Amount;
                        end;
                        IncomeDeductionConfiguration.Reset();
                        IncomeDeductionConfiguration.SetRange(Scale, EmployeeChangeRequest."Current Grade");
                        IncomeDeductionConfiguration.SetRange("Employee Posting Group", Emp."Employee Posting Group");
                        IncomeDeductionConfiguration.SetRange("Transaction Code", PayrollEmployeeTransaction."Transaction Code");
                        if IncomeDeductionConfiguration.FindFirst() then begin
                            PrevTransAmount := IncomeDeductionConfiguration.Amount;
                        end;
                        TransAmount := 0;
                        TransAmount := ProratePay(PayPeriod, CurrTransAmount, EffectiveDate, EndMonth) + ProratePay(PayPeriod, PrevTransAmount, PayPeriod, EffectiveDate);
                        PayrollEmployeeTransaction.Amount := TransAmount;
                        PayrollEmployeeTransaction.Modify();
                    end;
                until PayrollEmployeeTransaction.Next() = 0;
            end;
        end;
    end;

    Procedure GetTransactionAmount(Grade: Code[20]; EmpPostingGroup: Code[20]; TransCode: Code[20]): Decimal
    var
        IncomeDeductionConfiguration: Record "Income/Deduction Configuration";
    begin
        IncomeDeductionConfiguration.Reset();
        IncomeDeductionConfiguration.SetRange(Scale, Grade);
        IncomeDeductionConfiguration.SetRange("Employee Posting Group", EmpPostingGroup);
        IncomeDeductionConfiguration.SetRange("Transaction Code", TransCode);
        if IncomeDeductionConfiguration.FindFirst() then begin
            exit(IncomeDeductionConfiguration.Amount);
        end else begin
            exit;
        end;
    end;

    Procedure GetBasicSalary(Grade: Code[20]; Step: Code[20]; EmpPostingGroup: Code[20]): Decimal
    var
        SalaryScalePointers: Record "Salary Scale Pointers";
    begin
        SalaryScalePointers.Reset();
        SalaryScalePointers.SetRange(Scale, Grade);
        SalaryScalePointers.SetRange(Step, Step);
        SalaryScalePointers.SetRange("Employee Posting Group", EmpPostingGroup);
        if SalaryScalePointers.FindFirst() then begin
            exit(SalaryScalePointers."Basic Pay");
        end else begin
            exit;
        end;
    end;

    procedure IsIncrementMonth(PayPeriod: Date; EmpNo: Code[20]): Boolean
    var
        Emp: Record Employee;
        IncrementMonth: Integer;
        PayMonth: Integer;
    begin
        Emp.Get(EmpNo);
        if Emp."Employment Date" = 0D then
            exit(false);
        if Date2DMY(Emp."Employment Date", 3) = Date2DMY(Payperiod, 3) then
            exit(false);
        If Emp."Type of Employee" <> Emp."Type of Employee"::Permanent then
            exit(false);
        IncrementMonth := Date2DMY(Emp."Employment Date", 2);
        PayMonth := Date2DMY(PayPeriod, 2);
        if IncrementMonth = PayMonth then begin
            // CheckIfChangeRequestExists(EmpNo, PayPeriod);
            exit(true);
        end;
        exit(false);
    end;

    Procedure CheckIfChangeRequestExists(EmpNo: Code[20]; PayPeriod: Date): Boolean
    var
        Emp: Record Employee;
        NextPointer: Code[20];
        EmployeeChangeRequest: Record "Employee Change Request";
        EmployeeChangeRequestb: Record "Employee Change Request";
        NatureOfChange: Option " ","Bio Data","Next Of Kin","Asset Assignment","Emergency Contacts",Beneficiaries,"Medical Dependants",Qualifications,"Proffesional Bodies","Work History","Contract Renewal","New Contract","Payment Terms","Contract Change Condition","Employment Terms";
    begin
        Emp.Get(EmpNo);
        EmployeeChangeRequest.Reset();
        EmployeeChangeRequest.SetRange("Employee No", EmpNo);
        EmployeeChangeRequest.SetRange("Nature of Change", EmployeeChangeRequest."Nature of Change"::"Employment Terms");
        EmployeeChangeRequest.SetRange("Approval Status", EmployeeChangeRequest."Approval Status"::Approved);
        if EmployeeChangeRequest.FindSet() then begin
            repeat
                if (Date2DMY(EmployeeChangeRequest."Effective Date", 2) = Date2DMY(PayPeriod, 2)) and (Date2DMY(EmployeeChangeRequest."Effective Date", 3) = Date2DMY(PayPeriod, 3)) then begin
                    exit(true);
                end;
            until EmployeeChangeRequest.Next() = 0;
        end;
        NextPointer := GetNextPointer(Emp.Grade, Emp."Employee Posting Group", Emp.Pointer);
        if NextPointer = '' then
            exit(false);
        EmployeeChangeRequestb.Init();
        EmployeeChangeRequestb.Validate("Nature of Change", EmployeeChangeRequestb."Nature of Change"::"Employment Terms");
        EmployeeChangeRequestb.Validate("Employee No", EmpNo);
        EmployeeChangeRequestb.Validate("Effective Date", DMY2Date(Date2DMY(Emp."Employment Date", 1), Date2DMY(Emp."Employment Date", 2), Date2DMY(PayPeriod, 3)));
        EmployeeChangeRequestb.Validate("New Grade", Emp.Grade);
        EmployeeChangeRequestb.Validate("New Step", NextPointer);
        EmployeeChangeRequestb."Approval Status" := EmployeeChangeRequestb."Approval Status"::Approved;
        EmployeeChangeRequestb.Insert(true);
        exit(true);
    end;

    local Procedure GetNextPointer(Grade: Code[20]; EmpPostingGroup: Code[20]; CurrentPointer: Code[20]): Code[20]
    var
        SalaryScalePointers: Record "Salary Scale Pointers";
        SalaryScalePointersb: Record "Salary Scale Pointers";
    begin
        SalaryScalePointers.Reset();
        SalaryScalePointers.SetCurrentKey(Sequence);
        SalaryScalePointers.SetRange(Scale, Grade);
        SalaryScalePointers.SetRange("Employee Posting Group", EmpPostingGroup);
        SalaryScalePointers.SetRange(Step, CurrentPointer);
        if SalaryScalePointers.FindFirst() then begin
            SalaryScalePointersb.Reset();
            SalaryScalePointersb.SetCurrentKey(Sequence);
            SalaryScalePointersb.SetRange(Scale, Grade);
            SalaryScalePointersb.SetRange("Employee Posting Group", EmpPostingGroup);
            SalaryScalePointersb.SetRange(Sequence, SalaryScalePointers.Sequence + 1);
            if SalaryScalePointersb.FindFirst() then
                exit(SalaryScalePointersb.Step);
        end else begin
            exit('');
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling Ext", OnBeforesendEmployeeChangeRequestForApproval, '', false, false)]
    procedure OnBeforesendEmployeeChangeRequestForApproval(var EmployeeChangeRequest: Record "Employee Change Request")
    var
        UserSetup: Record "User Setup";
    begin
        Case EmployeeChangeRequest."Nature of Change" of
            EmployeeChangeRequest."Nature of Change"::"Employment Terms":
                begin
                    EmployeeChangeRequest.Testfield("Effective Date");
                    EmployeeChangeRequest.TestField("New Step");
                    EmployeeChangeRequest.TestField("New Grade");
                end;
            EmployeeChangeRequest."Nature of Change"::Transfer:
                begin
                    EmployeeChangeRequest.Testfield("Effective Date");
                    EmployeeChangeRequest.TestField("New Department");
                end;
        end;
    end;

    procedure GetGradeAllowances(Grade: Code[10]; EmpPostingGroup: Code[20]; var BasicPay: Decimal) TotalAllowance: Decimal
    var
        IncomeDeductionConfiguration: Record "Income/Deduction Configuration";
        SalaryScalePointers: Record "Salary Scale Pointers";
        Allowance: Decimal;

    begin
        Allowance := 0;
        TotalAllowance := 0;
        SalaryScalePointers.Reset();
        SalaryScalePointers.SetCurrentKey("Basic Pay");
        SalaryScalePointers.SetRange(Scale, Grade);
        SalaryScalePointers.SetRange("Employee Posting group", EmpPostingGroup);
        if SalaryScalePointers.FindFirst() then begin
            Allowance := SalaryScalePointers."Basic Pay";
        end;
        BasicPay := Allowance;
        IncomeDeductionConfiguration.Reset();
        IncomeDeductionConfiguration.SetCurrentKey(Amount);
        IncomeDeductionConfiguration.SetRange(Scale, Grade);
        IncomeDeductionConfiguration.SetFilter(Step, '');
        IncomeDeductionConfiguration.SetRange(Type, IncomeDeductionConfiguration.Type::Income);
        IncomeDeductionConfiguration.SetRange("Employee Posting group", EmpPostingGroup);
        if IncomeDeductionConfiguration.FindSet() then begin
            repeat
                Allowance += IncomeDeductionConfiguration.Amount;
            until IncomeDeductionConfiguration.Next() = 0;
        end;
        IncomeDeductionConfiguration.Reset();
        IncomeDeductionConfiguration.SetCurrentKey(Amount);
        IncomeDeductionConfiguration.SetRange(Scale, Grade);
        IncomeDeductionConfiguration.SetFilter(Step, '<>%1', '');
        IncomeDeductionConfiguration.SetRange(Type, IncomeDeductionConfiguration.Type::Income);
        IncomeDeductionConfiguration.SetRange("Employee Posting group", EmpPostingGroup);
        if IncomeDeductionConfiguration.FindSet() then begin
            repeat
                Allowance += IncomeDeductionConfiguration.Amount;
            until IncomeDeductionConfiguration.Next() = 0;
        end;
        TotalAllowance := Allowance;
        exit(TotalAllowance);
    end;

    local procedure GetEmployerDeductions(var BasicPay: Decimal; var GrossPay: Decimal) TotalDeduction: Decimal
    var
        payrollTransactionCodes: Record "Payroll Transaction Code";
        Amount: Decimal;
    begin
        TotalDeduction := 0;
        payrollTransactionCodes.Reset();
        PayrollTransactionCodes.SetRange("Transaction Type", PayrollTransactionCodes."Transaction Type"::Deduction);
        PayrollTransactionCodes.SetRange("Include Employer Deduction", true);
        if PayrollTransactionCodes.FindSet() then begin
            repeat
                Case PayrollTransactionCodes."Calculation Method" of
                    payrollTransactionCodes."Calculation Method"::"Flat Amount":
                        begin
                            Amount := PayrollTransactionCodes.Amount;
                        end;
                    PayrollTransactionCodes."Calculation Method"::"% of Basic pay":
                        begin
                            Amount := (PayrollTransactionCodes.Amount / 100) * BasicPay;
                        end;
                    PayrollTransactionCodes."Calculation Method"::"% of Gross Pay":
                        begin
                            Amount := (PayrollTransactionCodes.Amount / 100) * GrossPay;
                        end;
                    PayrollTransactionCodes."Calculation Method"::"% of Regular Pay":
                        begin
                            Amount := (PayrollTransactionCodes.Amount / 100) * GrossPay;
                        end;
                    PayrollTransactionCodes."Calculation Method"::Formula:
                        begin
                            Amount := fnFormulaResult(fnPureFormula(PayrollTransactionCodes."Is Formula for employer", BasicPay, GrossPay));
                        end;
                end;
                TotalDeduction += Amount;
            until PayrollTransactionCodes.Next() = 0;
        end;
    end;

    local procedure fnPureFormula(strFormula: Text[250]; BasicPay: Decimal; GrossPay: Decimal) Formula: Text[250]
    var
        Where: Text[30];
        Which: Text[30];
        i: Integer;
        TransCode: Code[20];
        Char: Text[1];
        FirstBracket: Integer;
        StartCopy: Boolean;
        FinalFormula: Text[250];
        TransCodeAmount: Decimal;
        AccSchedLine: Record "Acc. Schedule Line";
        ColumnLayout: Record "Column Layout";
        CalcAddCurr: Boolean;
        AccSchedMgt: Codeunit AccSchedManagement;
    begin
        TransCode := '';
        for i := 1 to StrLen(strFormula) do begin
            Char := CopyStr(strFormula, i, 1);
            if Char = '[' then StartCopy := true;

            if StartCopy then TransCode := TransCode + Char;
            //Copy Characters as long as is not within []
            if not StartCopy then
                FinalFormula := FinalFormula + Char;
            if Char = ']' then begin
                StartCopy := false;
                //Get Transcode
                Where := '=';
                Which := '[]';
                TransCode := DelChr(TransCode, Where, Which);
                //Get TransCodeAmount
                TransCodeAmount := GetTempTransAmount(TransCode, BasicPay, GrossPay);
                //Reset Transcode
                TransCode := '';
                //Get Final Formula
                FinalFormula := FinalFormula + Format(TransCodeAmount);
                //End Get Transcode
            end;
        end;
        Formula := FinalFormula;
    end;

    local procedure GetTempTransAmount(TransCode: Code[20]; BasicPay: Decimal; GrossPay: Decimal) Amount: Decimal
    begin
        Case TransCode of
            'BPAY':
                begin
                    Amount := BasicPay;
                end;
            'GPAY':
                begin
                    Amount := GrossPay;
                end;
            else
                exit(0);
        end;
    end;

    procedure GetGradeAmount(Grade: Code[10]; EmpPostingGroup: Code[20]): Decimal
    var
        GrossPay: Decimal;
        TotalAllowance: Decimal;
        BasicPay: Decimal;
        EmployerDeductions: Decimal;
    begin
        GrossPay := 0;
        TotalAllowance := 0;
        GrossPay := GetGradeAllowances(Grade, EmpPostingGroup, BasicPay);
        EmployerDeductions := GetEmployerDeductions(BasicPay, GrossPay);
        exit(GrossPay + EmployerDeductions);
    end;

    Procedure GetEarningsPerGrade(EmpNo: Code[20]; PayrollPeriod: Date)
    var
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollEmployeeTransactionb: Record "Payroll Employee Transaction";
        IncomeDeductionConfiguration: Record "Income/Deduction Configuration";
        IncomeDeductionConfigurationb: Record "Income/Deduction Configuration";
        Emp: Record Employee;
    begin
        Emp.Get(EmpNo);
        IncomeDeductionConfiguration.Reset();
        IncomeDeductionConfiguration.SetRange(Scale, Emp.Grade);
        IncomeDeductionConfiguration.SetRange("Employee Posting group", Emp."Employee Posting Group");
        IncomeDeductionConfiguration.SetRange(Type, IncomeDeductionConfiguration.Type::Income);
        if IncomeDeductionConfiguration.FindSet() then begin
            repeat
                if IncomeDeductionConfiguration.Step <> '' then begin
                    if Emp.Pointer = IncomeDeductionConfiguration.Step then begin
                        PayrollEmployeeTransaction.Reset();
                        PayrollEmployeeTransaction.SetRange("Employee Code", EmpNo);
                        PayrollEmployeeTransaction.SetRange("Payroll Period", PayrollPeriod);
                        PayrollEmployeeTransaction.SetRange("Transaction Code", IncomeDeductionConfiguration."Transaction Code");
                        if PayrollEmployeeTransaction.FindFirst() then begin
                            PayrollEmployeeTransaction.Amount := IncomeDeductionConfiguration.Amount;
                            PayrollEmployeeTransaction.Modify();
                        end else begin
                            PayrollEmployeeTransaction.Init();
                            PayrollEmployeeTransaction.Validate("Employee Code", EmpNo);
                            PayrollEmployeeTransaction.Validate("Payroll Period", PayrollPeriod);
                            PayrollEmployeeTransaction.Validate("Transaction Code", IncomeDeductionConfiguration."Transaction Code");
                            PayrollEmployeeTransaction.Amount := IncomeDeductionConfiguration.Amount;
                            PayrollEmployeeTransaction.Insert(true);
                        end;
                    end;
                end else begin
                    PayrollEmployeeTransaction.Reset();
                    PayrollEmployeeTransaction.SetRange("Employee Code", EmpNo);
                    PayrollEmployeeTransaction.SetRange("Payroll Period", PayrollPeriod);
                    PayrollEmployeeTransaction.SetRange("Transaction Code", IncomeDeductionConfiguration."Transaction Code");
                    if PayrollEmployeeTransaction.FindFirst() then begin
                        PayrollEmployeeTransaction.Amount := IncomeDeductionConfiguration.Amount;
                        PayrollEmployeeTransaction.Modify();
                    end else begin
                        PayrollEmployeeTransaction.Init();
                        PayrollEmployeeTransaction.Validate("Employee Code", EmpNo);
                        PayrollEmployeeTransaction.Validate("Payroll Period", PayrollPeriod);
                        PayrollEmployeeTransaction.Validate("Transaction Code", IncomeDeductionConfiguration."Transaction Code");
                        PayrollEmployeeTransaction.Amount := IncomeDeductionConfiguration.Amount;
                        PayrollEmployeeTransaction.Insert(true);
                    end;
                end;
            until IncomeDeductionConfiguration.Next() = 0;
        end;
    end;

    Procedure LessthanathirdRule(EmpNo: Code[20]; PayrollPeriod: Date; GrossPay: Decimal; NetPay: Decimal): Boolean
    var
        Emp: Record Employee;
    begin
        Emp.Get(EmpNo);
        if NetPay < ((1 / 3) * GrossPay) then
            exit(true)
        else
            exit(false);
    end;

    Procedure RemoveEmployeeAllowancesPerDimension(EmpNo: Code[20]; PayrollPeriod: Date)
    var
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        DimensionIncomeConfiguration: Record "Dimension Income Configuration";
        DimensionIncomeConfigurationb: Record "Dimension Income Configuration";
        Dimension: Record Dimension;
        DimensionValue: Record "Dimension Value";
    begin
        Dimension.Reset();
        Dimension.SetRange(Blocked, false);
        if Dimension.FindSet() then begin
            repeat
                DimensionValue.Reset();
                DimensionValue.SetRange("Dimension Code", Dimension."Code");
                DimensionValue.SetRange(Blocked, false);
                if DimensionValue.FindSet() then begin
                    repeat
                        DimensionIncomeConfiguration.Reset();
                        DimensionIncomeConfiguration.SetRange("Dimension Code", Dimension."Code");
                        DimensionIncomeConfiguration.SetRange("Dimension Value", DimensionValue."Code");
                        if DimensionIncomeConfiguration.FindSet() then begin
                            repeat
                                PayrollEmployeeTransaction.Reset();
                                PayrollEmployeeTransaction.SetRange("Employee Code", EmpNo);
                                PayrollEmployeeTransaction.SetRange("Payroll Period", PayrollPeriod);
                                PayrollEmployeeTransaction.SetRange("Transaction Code", DimensionIncomeConfiguration."Transaction Code");
                                if PayrollEmployeeTransaction.FindFirst() then begin
                                    PayrollEmployeeTransaction.Delete(true);
                                end;
                            until DimensionIncomeConfiguration.Next() = 0;
                        end;
                    until DimensionValue.Next() = 0;
                end;
            until Dimension.Next() = 0;
        end;
    end;

    Procedure GetEmployeeAllowancesPerDimension(EmpNo: Code[20]; PayrollPeriod: Date)
    var
        Emp: Record Employee;
        Dimension: Record Dimension;
        DimensionValue: Record "Dimension Value";
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollEmployeeTransactionb: Record "Payroll Employee Transaction";
        DimensionIncomeConfiguration: Record "Dimension Income Configuration";
        DimensionIncomeConfigurationb: Record "Dimension Income Configuration";
    begin
        Emp.Get(EmpNo);
        Dimension.Reset();
        Dimension.SetRange(Blocked, false);
        if Dimension.FindSet() then begin
            repeat
                DimensionValue.Reset();
                DimensionValue.SetRange("Dimension Code", Dimension."Code");
                DimensionValue.SetRange(Blocked, false);
                if DimensionValue.FindSet() then begin
                    repeat
                        DimensionIncomeConfiguration.Reset();
                        DimensionIncomeConfiguration.SetRange("Dimension Code", Dimension."Code");
                        DimensionIncomeConfiguration.SetRange("Dimension Value", DimensionValue."Code");
                        DimensionIncomeConfiguration.SetRange("Employee Posting group", Emp."Employee Posting Group");
                        IF DimensionValue."Global Dimension No." = 1 THEN
                            DimensionIncomeConfiguration.SetRange("Dimension Value", Emp."Global Dimension 1 Code");
                        IF DimensionValue."Global Dimension No." = 2 THEN
                            DimensionIncomeConfiguration.SetRange("Dimension Value", Emp."Global Dimension 2 Code");
                        IF DimensionValue."Global Dimension No." = 3 THEN
                            DimensionIncomeConfiguration.SetRange("Dimension Value", Emp."Global Dimension 3 Code");
                        if DimensionIncomeConfiguration.FindSet() then begin
                            repeat
                                IF DimensionIncomeConfiguration.Grade <> '' then begin
                                    if Emp.Grade = DimensionIncomeConfiguration.Grade then begin
                                        PayrollEmployeeTransaction.Reset();
                                        PayrollEmployeeTransaction.SetRange("Employee Code", EmpNo);
                                        PayrollEmployeeTransaction.SetRange("Payroll Period", PayrollPeriod);
                                        PayrollEmployeeTransaction.SetRange("Transaction Code", DimensionIncomeConfiguration."Transaction Code");
                                        if PayrollEmployeeTransaction.FindFirst() then begin
                                            PayrollEmployeeTransaction.Validate(Amount, DimensionIncomeConfiguration.Amount);
                                            PayrollEmployeeTransaction.Modify();
                                            Proratetransfer(EmpNo, PayrollPeriod, DimensionIncomeConfiguration."Transaction Code");
                                        end else begin
                                            PayrollEmployeeTransaction.Init();
                                            PayrollEmployeeTransaction.Validate("Employee Code", EmpNo);
                                            PayrollEmployeeTransaction.Validate("Payroll Period", PayrollPeriod);
                                            PayrollEmployeeTransaction.Validate("Transaction Code", DimensionIncomeConfiguration."Transaction Code");
                                            PayrollEmployeeTransaction.Validate(Amount, DimensionIncomeConfiguration.Amount);
                                            PayrollEmployeeTransaction.Insert(true);
                                            Proratetransfer(EmpNo, PayrollPeriod, DimensionIncomeConfiguration."Transaction Code");
                                        end;
                                    end
                                end else begin
                                    PayrollEmployeeTransactionb.Reset();
                                    PayrollEmployeeTransactionb.SetRange("Employee Code", EmpNo);
                                    PayrollEmployeeTransactionb.SetRange("Payroll Period", PayrollPeriod);
                                    PayrollEmployeeTransactionb.SetRange("Transaction Code", DimensionIncomeConfiguration."Transaction Code");
                                    if PayrollEmployeeTransactionb.FindFirst() then begin
                                        PayrollEmployeeTransactionb.Validate(Amount, DimensionIncomeConfiguration.Amount);
                                        PayrollEmployeeTransactionb.Modify();
                                        Proratetransfer(EmpNo, PayrollPeriod, DimensionIncomeConfiguration."Transaction Code");
                                    end else begin
                                        PayrollEmployeeTransactionb.Init();
                                        PayrollEmployeeTransactionb.Validate("Employee Code", EmpNo);
                                        PayrollEmployeeTransactionb.Validate("Payroll Period", PayrollPeriod);
                                        PayrollEmployeeTransactionb.Validate("Transaction Code", DimensionIncomeConfiguration."Transaction Code");
                                        PayrollEmployeeTransactionb.Validate(Amount, DimensionIncomeConfiguration.Amount);
                                        PayrollEmployeeTransactionb.Insert(true);
                                        Proratetransfer(EmpNo, PayrollPeriod, DimensionIncomeConfiguration."Transaction Code");
                                    end;
                                end;
                            until DimensionIncomeConfiguration.Next() = 0;
                        end;
                    until DimensionValue.Next() = 0;
                end;
            until Dimension.Next() = 0;
        end;
        ProcessPrevDimAllowances(EmpNo, PayrollPeriod);
    end;

    Local Procedure ProcessPrevDimAllowances(EmpNo: Code[20]; PayrollPeriod: Date)
    var
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollEmployeeTransactionb: Record "Payroll Employee Transaction";
        Emp: Record Employee;
        EndMonth: Date;
        EffectiveDate: Date;
        OldDim: Code[20];
        NewDim: Code[20];
        PreviousAllowance: Decimal;
        CurrentAllowance: Decimal;
        DimensionIncomeConfiguration: Record "Dimension Income Configuration";
        DimensionIncomeConfigurationb: Record "Dimension Income Configuration";
    begin
        CurrentAllowance := 0;
        PreviousAllowance := 0;
        Emp.Get(EmpNo);
        if not TransferExists(EmpNo, PayrollPeriod, EffectiveDate, OldDim, NewDim) then
            exit;
        EndMonth := CalcDate('<CM>', PayrollPeriod);
        DimensionIncomeConfiguration.Reset();
        DimensionIncomeConfiguration.SetRange("Dimension Code", 'DEPARTMENT');
        DimensionIncomeConfiguration.SetRange("Dimension Value", OldDim);
        DimensionIncomeConfiguration.SetRange(Grade, Emp.Grade);
        DimensionIncomeConfiguration.SetRange("Employee Posting Group", Emp."Employee Posting Group");
        if DimensionIncomeConfiguration.FindSet() then begin
            repeat
                PreviousAllowance := 0;
                CurrentAllowance := 0;
                PreviousAllowance := DimensionIncomeConfiguration.Amount;
                CurrentAllowance := GetDimensionAllowanceAmount(Emp.Grade, 'DEPARTMENT', NewDim, DimensionIncomeConfiguration."Transaction Code", Emp."Employee Posting Group");
                PayrollEmployeeTransaction.Reset();
                PayrollEmployeeTransaction.SetRange("Employee Code", EmpNo);
                PayrollEmployeeTransaction.SetRange("Payroll Period", PayrollPeriod);
                PayrollEmployeeTransaction.SetRange("Transaction Code", DimensionIncomeConfiguration."Transaction Code");
                if PayrollEmployeeTransaction.FindFirst() then begin
                    PayrollEmployeeTransaction.Amount := ProratePay(PayrollPeriod, PreviousAllowance, PayrollPeriod, EffectiveDate - 1) + ProratePay(PayrollPeriod, CurrentAllowance, EffectiveDate, EndMonth);
                    PayrollEmployeeTransaction.Modify();
                end else begin
                    PayrollEmployeeTransaction.Init();
                    PayrollEmployeeTransaction.Validate("Employee Code", EmpNo);
                    PayrollEmployeeTransaction.Validate("Payroll Period", PayrollPeriod);
                    PayrollEmployeeTransaction.Validate("Transaction Code", DimensionIncomeConfiguration."Transaction Code");
                    PayrollEmployeeTransaction.Validate(Amount, ProratePay(PayrollPeriod, PreviousAllowance, PayrollPeriod, EffectiveDate - 1) + ProratePay(PayrollPeriod, CurrentAllowance, EffectiveDate, EndMonth));
                    PayrollEmployeeTransaction.Insert(true);
                end;
            until DimensionIncomeConfiguration.Next() = 0;
        end else begin
            DimensionIncomeConfigurationb.Reset();
            DimensionIncomeConfigurationb.SetRange("Dimension Code", 'DEPARTMENT');
            DimensionIncomeConfigurationb.SetRange("Dimension Value", NewDim);
            DimensionIncomeConfigurationb.SetRange(Grade, Emp.Grade);
            DimensionIncomeConfigurationb.SetRange("Employee Posting Group", Emp."Employee Posting Group");
            if DimensionIncomeConfigurationb.FindSet() then begin
                repeat
                    PreviousAllowance := 0;
                    CurrentAllowance := 0;
                    PreviousAllowance := GetDimensionAllowanceAmount(Emp.Grade, 'DEPARTMENT', OldDim, DimensionIncomeConfigurationb."Transaction Code", Emp."Employee Posting Group");
                    CurrentAllowance := DimensionIncomeConfigurationb.Amount;
                    PayrollEmployeeTransaction.Reset();
                    PayrollEmployeeTransaction.SetRange("Employee Code", EmpNo);
                    PayrollEmployeeTransaction.SetRange("Payroll Period", PayrollPeriod);
                    PayrollEmployeeTransaction.SetRange("Transaction Code", DimensionIncomeConfigurationb."Transaction Code");
                    if PayrollEmployeeTransaction.FindFirst() then begin
                        PayrollEmployeeTransaction.Amount := ProratePay(PayrollPeriod, PreviousAllowance, PayrollPeriod, EffectiveDate - 1) + ProratePay(PayrollPeriod, CurrentAllowance, EffectiveDate, EndMonth);
                        PayrollEmployeeTransaction.Modify();
                    end else begin
                        PayrollEmployeeTransaction.Init();
                        PayrollEmployeeTransaction.Validate("Employee Code", EmpNo);
                        PayrollEmployeeTransaction.Validate("Payroll Period", PayrollPeriod);
                        PayrollEmployeeTransaction.Validate("Transaction Code", DimensionIncomeConfigurationb."Transaction Code");
                        PayrollEmployeeTransaction.Validate(Amount, ProratePay(PayrollPeriod, PreviousAllowance, PayrollPeriod, EffectiveDate - 1) + ProratePay(PayrollPeriod, CurrentAllowance, EffectiveDate, EndMonth));
                        PayrollEmployeeTransaction.Insert(true);
                    end;
                until DimensionIncomeConfigurationb.Next() = 0;
            end;
        end;
    end;

    Local Procedure Proratetransfer(EmpNo: Code[20]; PayrollPeriod: Date; TransactionCode: Code[20])
    var
        EffectiveDate: Date;
        OldDim: Code[20];
        NewDim: Code[20];
        AllowanceAmount: Decimal;
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        NewAllowanceAmount: Decimal;
        PrevAllowanceAmount: Decimal;
        EndMonth: Date;
        PreviousAllowance: Decimal;
        Emp: Record Employee;
    begin
        Emp.Get(EmpNo);
        EndMonth := CalcDate('<CM>', PayrollPeriod);
        if not TransferExists(EmpNo, PayrollPeriod, EffectiveDate, OldDim, NewDim) then
            exit;
        PayrollEmployeeTransaction.Reset();
        PayrollEmployeeTransaction.SetRange("Employee Code", EmpNo);
        PayrollEmployeeTransaction.SetRange("Payroll Period", PayrollPeriod);
        PayrollEmployeeTransaction.SetRange("Transaction Code", TransactionCode);
        if PayrollEmployeeTransaction.FindFirst() then begin
            AllowanceAmount := PayrollEmployeeTransaction.Amount;
            NewAllowanceAmount := 0;
            PrevAllowanceAmount := 0;
            NewAllowanceAmount := ProratePay(PayrollPeriod, AllowanceAmount, EffectiveDate, EndMonth);
            PreviousAllowance := GetDimensionAllowanceAmount(Emp.Grade, 'DEPARTMENT', OldDim, TransactionCode, Emp."Employee Posting Group");
            PrevAllowanceAmount := ProratePay(PayrollPeriod, PreviousAllowance, PayrollPeriod, EffectiveDate);
            PayrollEmployeeTransaction.Amount := NewAllowanceAmount + PrevAllowanceAmount;
            PayrollEmployeeTransaction.Modify();
        end;
    end;

    local Procedure GetBasicPay(EmpNo: Code[20]; PayrollPeriod: Date): Decimal
    var
        PayperiodTransaction: Record "Payroll Period Transaction";
    begin
        PayperiodTransaction.Reset();
        PayperiodTransaction.SetRange("Employee Code", EmpNo);
        PayperiodTransaction.SetRange("Payroll Period", PayrollPeriod);
        PayperiodTransaction.SetRange("Transaction Code", 'BPAY');
        if PayperiodTransaction.FindFirst() then begin
            exit(PayperiodTransaction.Amount);
        end else begin
            exit(0);
        end;
    end;

    local procedure GetTotalAllowances(EmpNo: Code[20]; PayrollPeriod: Date): Decimal
    var
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        TotalAllowance: Decimal;
        PayrollTransactionCode: Record "Payroll Transaction Code";
        PayperiodTransaction: Record "Payroll Period Transaction";
    begin
        TotalAllowance := 0;
        PayrollEmployeeTransaction.Reset();
        PayrollEmployeeTransaction.SetRange("Employee Code", EmpNo);
        PayrollEmployeeTransaction.SetRange("Payroll Period", PayrollPeriod);
        if PayrollEmployeeTransaction.FindSet() then begin
            repeat
                if PayrollTransactionCode.Get(PayrollEmployeeTransaction."Transaction Code") then begin
                    if PayrollTransactionCode."Transaction Type" = PayrollTransactionCode."Transaction Type"::Income then begin
                        PayperiodTransaction.Reset();
                        PayperiodTransaction.SetRange("Employee Code", EmpNo);
                        PayperiodTransaction.SetRange("Payroll Period", PayrollPeriod);
                        PayperiodTransaction.SetRange("Transaction Code", PayrollEmployeeTransaction."Transaction Code");
                        if PayperiodTransaction.FindFirst() then begin
                            TotalAllowance += PayperiodTransaction.Amount;
                        end else begin
                            TotalAllowance += PayrollEmployeeTransaction.Amount;
                        end;
                    end;
                end;
            until PayrollEmployeeTransaction.Next() = 0;
        end;
    end;

    local Procedure GetDimensionAllowanceAmount(Grade: Code[20]; DimensionCode: Code[20]; DimensionValue: Code[20]; TransactionCode: Code[20]; PostingGroup: Code[20]): Decimal
    var
        AllowanceAmount: Decimal;
        DimensionIncomeConfiguration: Record "Dimension Income Configuration";
    begin
        AllowanceAmount := 0;
        DimensionIncomeConfiguration.Reset();
        DimensionIncomeConfiguration.SetRange(Grade, Grade);
        DimensionIncomeConfiguration.SetRange("Dimension Code", DimensionCode);
        DimensionIncomeConfiguration.SetRange("Dimension Value", DimensionValue);
        DimensionIncomeConfiguration.SetRange("Transaction Code", TransactionCode);
        DimensionIncomeConfiguration.SetRange("Employee Posting Group", PostingGroup);
        if DimensionIncomeConfiguration.FindFirst() then begin
            AllowanceAmount := DimensionIncomeConfiguration.Amount;
            Exit(AllowanceAmount);
        end;
        DimensionIncomeConfiguration.Reset();
        DimensionIncomeConfiguration.SetRange(Grade, '');
        DimensionIncomeConfiguration.SetRange("Dimension Code", DimensionCode);
        DimensionIncomeConfiguration.SetRange("Dimension Value", DimensionValue);
        DimensionIncomeConfiguration.SetRange("Transaction Code", TransactionCode);
        if DimensionIncomeConfiguration.FindFirst() then begin
            AllowanceAmount := DimensionIncomeConfiguration.Amount;
            Exit(AllowanceAmount);
        end;
        exit(0);
    end;


    local Procedure TransferExists(EmpNo: Code[20]; PayrollPeriod: Date; var EffectiveDate: Date; var OldDim: Code[20]; var NewDim: Code[20]): Boolean
    var
        EmployeeChangeRequest: Record "Employee Change Request";
    begin
        EffectiveDate := 0D;
        OldDim := '';
        NewDim := '';
        EmployeeChangeRequest.Reset();
        EmployeeChangeRequest.SetRange("Employee No", EmpNo);
        EmployeeChangeRequest.SetRange("Nature of Change", EmployeeChangeRequest."Nature of Change"::Transfer);
        if EmployeeChangeRequest.FindSet() then begin
            repeat
                EmployeeChangeRequest.Testfield("Effective Date");
                if (Date2DMY(EmployeeChangeRequest."Effective Date", 2) = Date2DMY(PayrollPeriod, 2)) and (Date2DMY(EmployeeChangeRequest."Effective Date", 3) = Date2DMY(PayrollPeriod, 3)) then begin
                    EffectiveDate := EmployeeChangeRequest."Effective Date";
                    OldDim := EmployeeChangeRequest."Current Department";
                    NewDim := EmployeeChangeRequest."New Department";
                    exit(true);
                end;

            until EmployeeChangeRequest.Next() = 0;
        end
        else
            exit(false);
    end;

    Procedure MockPayroll(EmpNo: Code[20]; PayrollPeriod: Date)
    var
        BasicPay: Decimal;
        NetPay: Decimal;
        GrossPay: Decimal;
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollSalaryCard: Record "Payroll Salary Card";
        Summation: Decimal;
        PayrollTransactionCode: Record "Payroll Transaction Code";
    begin
        PayrollSalaryCard.Reset();
        PayrollSalaryCard.SetRange("Employee Code", EmpNo);
        if PayrollSalaryCard.FindFirst() then
            BasicPay := PayrollSalaryCard."Basic Pay";
        PayrollEmployeeTransaction.Reset();
        PayrollEmployeeTransaction.SetRange("Employee Code", EmpNo);
        if PayrollEmployeeTransaction.FindSet() then begin
            PayrollEmployeeTransaction.CalcSums(Amount);
            NetPay := BasicPay + (PayrollEmployeeTransaction.Amount);
        end else
            NetPay := BasicPay;
        if BasicPay = 0 then begin
            PayrollEmployeeTransaction.Reset();
            PayrollEmployeeTransaction.SetRange("Employee Code", EmpNo);
            if PayrollEmployeeTransaction.FindSet() then begin
                IF PayrollTransactionCode.Get(PayrollEmployeeTransaction."Transaction Code") THEN BEGIN
                    if PayrollTransactionCode."Transaction Type" = PayrollTransactionCode."Transaction Type"::Income then
                        BasicPay += PayrollEmployeeTransaction.Amount;
                end;
            end;
            if NetPay < ((1 / 3) * BasicPay) then
                error('Employee net pay exceeds a third of Basic Pay');
        end;
    end;
}

