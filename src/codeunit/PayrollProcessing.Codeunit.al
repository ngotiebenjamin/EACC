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
        curMaximumRelief: Decimal;
        currMinRelief: Decimal;
        curNssfEmployee: Decimal;
        curNssf_Employer_Factor: Decimal;
        curNHFAmount: Decimal;
        intNHIF_BasedOn: Option Gross,Basic,"Taxable Pay";
        intNHF_BasedOn: Option Gross,Basic,"Taxable Pay";
        NHF_Enabled: Boolean;
        NHFPercentage: Decimal;
        NHF_BaseAmount: Decimal;
        intNSSF_BasedOn: Option Gross,Basic;
        curDisabledLimit: Decimal;
        curMaxPensionContrib: Decimal;
        curRateTaxExPension: Decimal;
        curOOIMaxMonthlyContrb: Decimal;
        curOOIDecemberDedc: Decimal;
        curLoanMarketRate: Decimal;
        curLoanCorpRate: Decimal;
        curReliefPension: Decimal;
        curFringeBenefit: Decimal;
        TaxAccount: Code[20];
        salariesAcc: Code[20];
        PayablesAcc: Code[20];
        NSSFEMPyer: Code[20];
        PensionEMPyer: Code[20];
        NSSFEMPyee: Code[20];
        NHIFEMPyer: Code[20];
        NHIFEMPyee: Code[20];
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
        SecondaryTaxPercentage: Decimal;
        TaxablePension: Decimal;
        EmployeePayrollScales: Record "Employee Payroll Scales";
        PayrollTransactionJobs: Record "Payroll Transaction Jobs";
        EmployeeDonors: Record "Employee Donors";
        PayrollChargedGrants: Record "Payroll Charged Grants";
        EmployeeContractDetails: Record "Employee Contract Details";
        TaxableGratuity: Decimal;
        TaxFromGratuity: Decimal;
        NHIFReliefEnabled: Boolean;
        "NHIFRelief%": Decimal;
        CurNHIFRelief: Decimal;
        SelfPension: Decimal;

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
        prTransactionCodes: Record "Payroll Transaction Code";
        strExtractedFrml: Text[250];
        SpecialTransType: Option Ignore,"Defined Contribution","Home Ownership Savings Plan","Life Insurance","Owner Occupier Interest","Prescribed Benefit","Salary Arrears","Staff Loan","Value of Quarters",Morgage;
        TransactionType: Option Income,Deduction;
        curPensionCompany: Decimal;
        curTaxOnExcessPension: Decimal;
        curNhif_Base_Amount: Decimal;
        curNHIF: Decimal;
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
    begin
        VitalSetup.findfirst();

        curReliefPersonal := VitalSetup."Tax Relief";
        curReliefInsurance := VitalSetup."Insurance Relief";
        curReliefMorgage := VitalSetup."Mortgage Relief";
        curMaximumRelief := VitalSetup."Max Relief";
        curNssfEmployee := VitalSetup."NSSF Employee";
        curNssf_Employer_Factor := VitalSetup."NSSF Employer Factor";
        intNHIF_BasedOn := VitalSetup."NHIF Based on";
        intNHF_BasedOn := VitalSetup."NHF Based On";
        NHF_Enabled := VitalSetup."Activate NHF";
        SecondaryTaxPercentage := VitalSetup."Secondary Employee Tax %";
        if NHF_Enabled then
            VitalSetup.TestField("NHF %");
        NHFPercentage := VitalSetup."NHF %";
        curMaxPensionContrib := VitalSetup."Max Pension Contribution";
        curRateTaxExPension := VitalSetup."Tax On Excess Pension";
        curOOIMaxMonthlyContrb := VitalSetup."OOI Deduction";
        curOOIDecemberDedc := VitalSetup."OOI December";
        curLoanMarketRate := VitalSetup."Loan Market Rate";
        curLoanCorpRate := VitalSetup."Loan Corporate Rate";
        currMinRelief := VitalSetup."Minimum Relief Amount";
        curDisabledLimit := VitalSetup."Disbled Tax Limit";
        NHIFReliefEnabled := VitalSetup."Enable NHIF Relief";
        "NHIFRelief%" := VitalSetup."NHIF Relief %";
        CurSalaryRecoveryAmount := 0;
    end;

    procedure fnProcesspayroll(strEmpCode: Code[20]; dtDOE: Date; curBasicPay: Decimal; blnPaysPaye: Boolean; blnPaysNssf: Boolean; blnPaysNhif: Boolean; SelectedPeriod: Date; dtOpenPeriod: Date; Membership: Text[30]; ReferenceNo: Text[30]; dtTermination: Date; blnGetsPAYERelief: Boolean; Dept: Code[20]; blnInsuranceCertificate: Boolean; blnsIsSecondaryEmployee: Boolean)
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
        strExtractedFrml: Text[250];
        SpecialTransType: Option Ignore,"Defined Contribution","Home Ownership Savings Plan","Life Insurance","Owner Occupier Interest","Prescribed Benefit","Salary Arrears","Staff Loan","Value of Quarters",Mortgage,Pension,"Mortgage Relief";
        TransactionType: Option Income,Deduction;
        curPensionCompany: Decimal;
        curTaxOnExcessPension: Decimal;
        curNhif_Base_Amount: Decimal;
        curNHIF: Decimal;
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
        InsuranceCert: Boolean;
        IsContractRenewed: Boolean;
    begin
        if HREmp2.Get(strEmpCode) then
            HREmp2.TestField("Employee Posting Group");

        if HREmp2."Date of Leaving" <> 0D then
            dtDOE := HREmp2."Date of Leaving";

        dtOpenPeriod := fnGetOpenPeriod();

        fnInitialize;

        fnGetJournalDet(strEmpCode);

        IsContractRenewed := false;

        if SelectedPeriod <> dtOpenPeriod then exit;
        intMonth := Date2DMY(SelectedPeriod, 2);
        intYear := Date2DMY(SelectedPeriod, 3);


        EmployeeContractDetails.Reset();
        EmployeeContractDetails.SetRange("Employee No", strEmpCode);
        EmployeeContractDetails.SetRange("Contract Status", EmployeeContractDetails."Contract Status"::Active);
        if EmployeeContractDetails.FindFirst() then begin
            EmployeeDonors.Reset();
            EmployeeDonors.SetRange("Employee No", strEmpCode);
            //EmployeeDonors.SETRANGE("Contract Code",EmployeeContractDetails."Contract Code");
            EmployeeDonors.SetRange("Contract Line No", EmployeeContractDetails."Line No");
            if EmployeeDonors.FindSet then begin
                repeat
                    PayrollChargedGrants.Init;
                    PayrollChargedGrants."Emp Code" := strEmpCode;
                    PayrollChargedGrants."Payroll Period" := dtOpenPeriod;
                    PayrollChargedGrants."Period Month" := intMonth;
                    PayrollChargedGrants."Period Year" := intYear;
                    PayrollChargedGrants.Percentage := EmployeeDonors.Percentage;
                    PayrollChargedGrants."Grant Code" := EmployeeDonors."Donor Code";
                    if EmployeeDonors."Grant Activity" <> '' then
                        PayrollChargedGrants."Grant Code" := EmployeeDonors."Grant Activity";
                    PayrollChargedGrants.Insert;

                until EmployeeDonors.Next = 0;
            end;
            //      END ELSE
            //        ERROR('No active grant for employee no %1',strEmpCode);
        end;



        begin


            IsContractRenewed := GratuityCalculation.IanIsContractExpiredAndNotRenewed(strEmpCode, dtOpenPeriod);
            if not IsContractRenewed then begin
                if (Date2DMY(dtDOE, 2) = Date2DMY(dtOpenPeriod, 2)) and (Date2DMY(dtDOE, 3) = Date2DMY(dtOpenPeriod, 3)) and (Date2DMY(dtDOE, 1) <> 1) then begin
                    CountDaysofMonth := fnDaysInMonth(dtDOE);
                    DaysWorked := fnDaysWorked(dtDOE, false);
                    if Date2DMY(dtOpenPeriod, 1) <> Date2DMY(dtDOE, 1) then
                        curBasicPay := fnBasicPayProrated(strEmpCode, intMonth, intYear, curBasicPay, DaysWorked, CountDaysofMonth)
                    else
                        curBasicPay := curBasicPay;
                end;
            end;

            if not IsContractRenewed then begin
                if dtTermination <> 0D then begin
                    if (Date2DMY(dtTermination, 2) = Date2DMY(dtOpenPeriod, 2)) and (Date2DMY(dtTermination, 3) = Date2DMY(dtOpenPeriod, 3)) then begin
                        CountDaysofMonth := fnDaysInMonth(dtTermination);
                        DaysWorked := fnDaysWorked(dtTermination, true);
                        if Date2DMY(CalcDate('CM', dtOpenPeriod), 1) <> Date2DMY(dtTermination, 1) then
                            curBasicPay := fnBasicPayProrated(strEmpCode, intMonth, intYear, curBasicPay, DaysWorked, CountDaysofMonth)
                        else
                            curBasicPay := curBasicPay;
                    end;
                end;
            end;

            HREmp2.Get(strEmpCode);
            if HREmp2."Percentage To Hold" <> 0 then
                curBasicPay := curBasicPay - ((HREmp2."Percentage To Hold" / 100) * curBasicPay);

            curBPAYBal := 0;
            salCard.Reset();
            salCard.SetRange(salCard."Employee Code", strEmpCode);
            if salCard.Find('-') then begin
                curBPAYBal := curBasicPay;
            end;

            curNSSF := 0;
            curNHIF := 0;
            curNHFAmount := 0;
            curPAYE := 0;
            curPayeArrears := 0;
            curTotalDeductions := 0;


            CurGratuityAMount := 0;
            salCard.Get(strEmpCode);
            CurGratuityAMount := GratuityCalculation.IanCalculateGratuityAmount(strEmpCode, SelectedPeriod, salCard."Basic Pay");
            if CurGratuityAMount > 0 then begin
                prTransactionCodes.Reset();
                prTransactionCodes.SetRange("Special Transactions", prTransactionCodes."Special Transactions"::Gratuity);
                if prTransactionCodes.FindFirst() then begin

                    prEmployeeTransactions.Init;
                    prEmployeeTransactions.Validate("Employee Code", strEmpCode);
                    prEmployeeTransactions.Validate("Transaction Code", prTransactionCodes."Transaction Code");
                    prEmployeeTransactions.Validate(Amount, CurGratuityAMount);
                    prEmployeeTransactions."Temporary Transaction" := true;
                    if not prEmployeeTransactions.Get(strEmpCode, prTransactionCodes."Transaction Code", dtOpenPeriod, intMonth, intYear) then
                        prEmployeeTransactions.Insert else begin
                        if prEmployeeTransactions.Get(strEmpCode, prTransactionCodes."Transaction Code", dtOpenPeriod, intMonth, intYear) then begin
                            prEmployeeTransactions.Amount := CurGratuityAMount;
                            prEmployeeTransactions.Modify(true);
                        end;
                    end;
                end;
            end;



            /*curTransAmount := CurGratuityAMount;
            strTransDescription := 'Gratuity';
            TGroup := 'ALLOWANCE'; TGroupOrder := 3; TSubGroupOrder := 0;
            fnUpdatePeriodTrans(strEmpCode, 'GRAT', TGroup, TGroupOrder,
                               TSubGroupOrder, strTransDescription, curTransAmount, CurGratuityAMount,
                               intMonth, intYear,Membership,ReferenceNo,SelectedPeriod,Dept,
                               GratuityAccount,JournalPostAs::Debit,JournalPostingType::"G/L Account",''
                               ,CoopParameters::none,TRUE,PostInGlobal::ERP,'');*/



            curTransAmount := Round(curBasicPay, 0.1, '=');
            strTransDescription := 'Basic Pay';
            TGroup := 'BASIC SALARY';
            TGroupOrder := 1;
            TSubGroupOrder := 1;
            fnUpdatePeriodTrans(strEmpCode, 'BPAY', TGroup, TGroupOrder,
                               TSubGroupOrder, strTransDescription, curTransAmount, curBPAYBal,
                               intMonth, intYear, Membership, ReferenceNo, SelectedPeriod, Dept,
                               salariesAcc, JournalPostAs::Debit, JournalPostingType::"G/L Account", ''
                               , CoopParameters::none, true, PostInGlobal::ERP, '');

            HREmp2.Get(strEmpCode);

            prTransactionCodes.Reset();
            prTransactionCodes.SetRange("For Every Employee", true);
            prTransactionCodes.SetFilter("Specific Month", '=%1', 0);
            if prTransactionCodes.FindSet then begin
                repeat

                    prEmployeeTransactions.Reset();
                    prEmployeeTransactions.SetRange("Transaction Code", prTransactionCodes."Transaction Code");
                    if prEmployeeTransactions.FindSet then
                        prEmployeeTransactions.DeleteAll;

                    prEmployeeTransactions.Init;
                    prEmployeeTransactions.Validate("Employee Code", strEmpCode);
                    prEmployeeTransactions.Validate("Transaction Code", prTransactionCodes."Transaction Code");
                    prEmployeeTransactions.Validate("Payroll Period", SelectedPeriod);
                    prTransactionCodes.Get(prEmployeeTransactions."Transaction Code");
                    if prTransactionCodes."P10 Allowance Type" in [prTransactionCodes."P10 Allowance Type"::Leave] then begin
                        if (EmployeePayrollScales.Get(HREmp2.Grade)) and (CalcDate('1Y', HREmp2."Employment Date") < Today) then begin
                            prEmployeeTransactions.Amount := EmployeePayrollScales."Leave Allowance Amount";
                            prEmployeeTransactions."Temporary Transaction" := true;
                        end;
                    end else
                        prEmployeeTransactions.Validate(Amount, prTransactionCodes.Amount);
                    if not prEmployeeTransactions.Get(strEmpCode, prTransactionCodes."Transaction Code", SelectedPeriod, intMonth, intYear) then begin
                        if (prTransactionCodes."Employee Category" in [prTransactionCodes."Employee Category"::"Long Term"]) then
                            if HREmp2."Long Term" then
                                prEmployeeTransactions.Insert;
                        if (prTransactionCodes."Employee Category" in [prTransactionCodes."Employee Category"::"Short Term"]) then
                            if not HREmp2."Long Term" then
                                prEmployeeTransactions.Insert;
                        if (prTransactionCodes."Employee Category" in [prTransactionCodes."Employee Category"::Both]) then
                            prEmployeeTransactions.Insert;
                    end else begin
                        if prTransactionCodes."P10 Allowance Type" in [prTransactionCodes."P10 Allowance Type"::Leave] then begin
                            if EmployeePayrollScales.Get(HREmp2.Grade) then begin
                                prEmployeeTransactions.Amount := EmployeePayrollScales."Leave Allowance Amount";
                            end
                        end else
                            prEmployeeTransactions.Amount := prTransactionCodes.Amount;
                        if prTransactionCodes."Employee Category" in [prTransactionCodes."Employee Category"::"Long Term"] then
                            if HREmp2."Long Term" then
                                prEmployeeTransactions.Modify(true);
                        if prTransactionCodes."Employee Category" in [prTransactionCodes."Employee Category"::"Short Term"] then
                            if not HREmp2."Long Term" then
                                prEmployeeTransactions.Modify(true);
                        if prTransactionCodes."Employee Category" in [prTransactionCodes."Employee Category"::Both] then
                            prEmployeeTransactions.Modify(true);
                    end;
                until prTransactionCodes.Next = 0;
            end;


            prTransactionCodes.Reset();
            prTransactionCodes.SetRange("For Every Employee", true);
            prTransactionCodes.SetFilter("Specific Month", '>%1', 0);
            if prTransactionCodes.FindSet then begin
                repeat
                    if prTransactionCodes."Specific Month" = intMonth then begin
                        prEmployeeTransactions.Init;
                        prEmployeeTransactions.Validate("Employee Code", strEmpCode);
                        prEmployeeTransactions.Validate("Transaction Code", prTransactionCodes."Transaction Code");
                        prEmployeeTransactions.Validate("Payroll Period", SelectedPeriod);
                        prTransactionCodes.Get(prEmployeeTransactions."Transaction Code");
                        prEmployeeTransactions."Temporary Transaction" := true;
                        if prTransactionCodes."P10 Allowance Type" in [prTransactionCodes."P10 Allowance Type"::Leave] then begin
                            if EmployeePayrollScales.Get(HREmp2.Grade) then begin
                                prEmployeeTransactions.Amount := EmployeePayrollScales."Leave Allowance Amount";
                                prEmployeeTransactions."Temporary Transaction" := true;
                            end;
                        end else
                            prEmployeeTransactions.Validate(Amount, prTransactionCodes.Amount);
                        if not prEmployeeTransactions.Get(strEmpCode, prTransactionCodes."Transaction Code", SelectedPeriod, intMonth, intYear) then begin
                            if prTransactionCodes."Employee Category" in [prTransactionCodes."Employee Category"::"Long Term"] then
                                if HREmp2."Long Term" then
                                    prEmployeeTransactions.Insert;
                            if prTransactionCodes."Employee Category" in [prTransactionCodes."Employee Category"::"Short Term"] then
                                if not HREmp2."Long Term" then
                                    prEmployeeTransactions.Insert;
                            if prTransactionCodes."Employee Category" in [prTransactionCodes."Employee Category"::Both] then
                                prEmployeeTransactions.Insert;
                        end else begin
                            if prTransactionCodes."P10 Allowance Type" in [prTransactionCodes."P10 Allowance Type"::Leave] then begin
                                if EmployeePayrollScales.Get(HREmp2.Grade) then begin
                                    prEmployeeTransactions.Amount := EmployeePayrollScales."Leave Allowance Amount";
                                end
                            end else
                                prEmployeeTransactions.Amount := prTransactionCodes.Amount;
                            if prTransactionCodes."Employee Category" in [prTransactionCodes."Employee Category"::"Long Term"] then
                                if HREmp2."Long Term" then
                                    prEmployeeTransactions.Modify(true);
                            if prTransactionCodes."Employee Category" in [prTransactionCodes."Employee Category"::"Short Term"] then
                                if not HREmp2."Long Term" then
                                    prEmployeeTransactions.Modify(true);
                            if prTransactionCodes."Employee Category" in [prTransactionCodes."Employee Category"::Both] then
                                prEmployeeTransactions.Modify(true);
                        end;
                    end;
                until prTransactionCodes.Next = 0;
            end;

            if HREmp2."Job Title" <> '' then begin
                PayrollTransactionJobs.Reset();
                PayrollTransactionJobs.SetRange("Job Id", HREmp2."Job Title");
                if PayrollTransactionJobs.FindFirst() then begin
                    repeat
                        prEmployeeTransactions.Init;
                        prEmployeeTransactions.Validate("Transaction Code", PayrollTransactionJobs."Transaction Code");
                        prEmployeeTransactions.Validate("Employee Code", strEmpCode);
                        prEmployeeTransactions.Validate(Amount, PayrollTransactionJobs.Amount);
                        if not prEmployeeTransactions.Get(strEmpCode, PayrollTransactionJobs."Transaction Code", dtOpenPeriod, intMonth, intYear) then
                            prEmployeeTransactions.Insert
                        else begin
                            if prEmployeeTransactions.Get(strEmpCode, PayrollTransactionJobs."Transaction Code", dtOpenPeriod, intMonth, intYear) then begin
                                prEmployeeTransactions.Amount := PayrollTransactionJobs.Amount;
                                prEmployeeTransactions.Modify(true);
                            end;
                        end;
                    until PayrollTransactionJobs.Next = 0;
                end;
            end;


            //Get Earnings
            prEmployeeTransactions.Reset();
            prEmployeeTransactions.SetRange(prEmployeeTransactions."Employee Code", strEmpCode);
            prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Month", intMonth);
            prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Year", intYear);
            prEmployeeTransactions.SetRange("Payroll Period", SelectedPeriod);
            prEmployeeTransactions.SetRange(prEmployeeTransactions.Stopped, false);
            if prEmployeeTransactions.Find('-') then begin
                curTotAllowances := 0;
                repeat
                    prTransactionCodes.Reset();
                    prTransactionCodes.SetRange(prTransactionCodes."Transaction Code", prEmployeeTransactions."Transaction Code");
                    prTransactionCodes.SetRange(prTransactionCodes."Transaction Type", prTransactionCodes."Transaction Type"::Income);
                    if prTransactionCodes.Find('-') then begin

                        curTransAmount := 0;
                        curTransBalance := 0;
                        strTransDescription := '';
                        strExtractedFrml := '';
                        curIncludeinNet := 0;
                        if prTransactionCodes."Is Formula" then begin
                            if prTransactionCodes."Special Transactions" in [prTransactionCodes."Special Transactions"::"Acting Allowance"] then
                                strExtractedFrml := fnPureFormula(strEmpCode, intMonth, intYear, prTransactionCodes.Formula, true, prEmployeeTransactions."Transaction Code")
                            else
                                strExtractedFrml := fnPureFormula(strEmpCode, intMonth, intYear, prTransactionCodes.Formula, false, prEmployeeTransactions."Transaction Code");
                            curTransAmount := Round(fnFormulaResult(strExtractedFrml), 0.1, '=');
                            if prTransactionCodes."Has Upper Limit" then begin
                                prTransactionCodes.TestField("Upper Limit");
                                if curTransAmount >= prTransactionCodes."Upper Limit" then
                                    curTransAmount := curTransAmount
                                else
                                    curTransAmount := prTransactionCodes."Upper Limit";
                            end;
                            prEmployeeTransactions.Amount := curTransAmount;
                            prEmployeeTransactions.Modify(true);
                        end else begin
                            curTransAmount := prEmployeeTransactions.Amount;
                        end;
                        /*IF prTransactionCodes."P10 Allowance Type" IN [prTransactionCodes."P10 Allowance Type"::Leave] THEN
                          IF IanCheckLeaveAllowanceEntries(strEmpCode,SelectedPeriod,intYear) THEN
                            ERROR('Employee No. [%1] Has already been paid leave allowance',strEmpCode)
                          ELSE BEGIN
                            IanCreateLeaveAllowanceEntries(strEmpCode,SelectedPeriod,intYear,prEmployeeTransactions.Amount);
                            END;*/
                        if prTransactionCodes."Balance Type" = prTransactionCodes."Balance Type"::None then
                            curTransBalance := 0;
                        if prTransactionCodes."Balance Type" = prTransactionCodes."Balance Type"::Increasing then
                            curTransBalance := prEmployeeTransactions.Balance + curTransAmount;
                        if prTransactionCodes."Balance Type" = prTransactionCodes."Balance Type"::Reducing then
                            curTransBalance := prEmployeeTransactions.Balance - curTransAmount;
                        if prTransactionCodes."Include in Net" = true then begin
                            curIncludeinNet := curTransAmount;
                        end;
                        if not (prTransactionCodes."Special Transactions" in [prTransactionCodes."Special Transactions"::Gratuity]) then begin
                            if (Date2DMY(dtDOE, 2) = Date2DMY(dtOpenPeriod, 2)) and (Date2DMY(dtDOE, 3) = Date2DMY(dtOpenPeriod, 3)) and (Date2DMY(dtDOE, 1) <> 1) then begin
                                CountDaysofMonth := fnDaysInMonth(dtDOE);
                                DaysWorked := fnDaysWorked(dtDOE, false);
                                curTransAmount := fnBasicPayProrated(strEmpCode, intMonth, intYear, curTransAmount, DaysWorked, CountDaysofMonth)
                            end;

                            //Prorate Basic Pay on    {What if someone leaves within the same month they are employed}
                            if not IsContractRenewed then begin
                                if dtTermination <> 0D then begin
                                    if (Date2DMY(dtTermination, 2) = Date2DMY(dtOpenPeriod, 2)) and (Date2DMY(dtTermination, 3) = Date2DMY(dtOpenPeriod, 3)) then begin
                                        CountDaysofMonth := fnDaysInMonth(dtTermination);
                                        DaysWorked := fnDaysWorked(dtTermination, true);
                                        curTransAmount := fnBasicPayProrated(strEmpCode, intMonth, intYear, curTransAmount, DaysWorked, CountDaysofMonth)
                                    end;
                                end;
                            end;
                        end;
                        // Prorate Allowances Here

                        //Add Non Taxable Here
                        if (not prTransactionCodes.Taxable) and (prTransactionCodes."Special Transactions" =
                        prTransactionCodes."Special Transactions"::None) then
                            curNonTaxable := curNonTaxable + curTransAmount;

                        //Added to ensure special transaction that are not taxable are not inlcuded in list of Allowances
                        if (not prTransactionCodes.Taxable) and (prTransactionCodes."Special Transactions" <>
                        prTransactionCodes."Special Transactions"::None) then
                            curTransAmount := 0;

                        curTotAllowances := curTotAllowances + Round(curTransAmount, 0.1, '=');
                        curTransAmount := Round(curTransAmount, 0.1, '=');
                        curTransBalance := curTransBalance;
                        strTransDescription := prTransactionCodes."Transaction Name";

                        TGroup := 'ALLOWANCE';
                        TGroupOrder := 3;
                        TSubGroupOrder := 0;

                        JournalPostingType := JournalPostingType::" ";
                        JournalAc := '';
                        if prTransactionCodes.Subledger <> prTransactionCodes.Subledger::" " then begin


                            if prTransactionCodes.Subledger = prTransactionCodes.Subledger::Customer then begin

                                Customer.Reset();
                                Customer.SetRange(Customer."No.", strEmpCode);
                                if Customer.Find('-') then begin
                                    JournalAc := strEmpCode;
                                    JournalPostingType := JournalPostingType::Customer;
                                end;
                            end;

                            if prTransactionCodes.Subledger = prTransactionCodes.Subledger::Vendor then begin
                                HREmployes.Reset();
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
                        prTransactionCodes."coop parameters", false, PostInGlobal::ERP, '');
                    end;
                until prEmployeeTransactions.Next = 0;
            end;

            curGrossPay := (curBasicPay + curTotAllowances + curSalaryArrears + curIncludeGross) - CurSalaryRecoveryAmount;
            curTransAmount := Round(curGrossPay, 0.01, '>');

            strTransDescription := 'Gross Pay';
            TGroup := 'GROSS PAY';
            TGroupOrder := 4;
            TSubGroupOrder := 0;
            fnUpdatePeriodTrans(strEmpCode, 'GPAY', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription, curTransAmount, 0, intMonth,
             intYear, '', '', SelectedPeriod, Dept, '', JournalPostAs::Debit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", '');

            if blnPaysNssf then
                curNSSF := IanGetNSSFAmount(curGrossPay);
            curTransAmount := round(curNSSF, 0.1, '=');

            strTransDescription := 'N.S.S.F';
            TGroup := 'STATUTORIES';
            TGroupOrder := 7;
            TSubGroupOrder := 1;
            fnUpdatePeriodTrans(strEmpCode, 'NSSF', TGroup, TGroupOrder, TSubGroupOrder,
            strTransDescription, curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
            NSSFEMPyee, JournalPostAs::Credit, JournalPostingType::"G/L Account", '', CoopParameters::NSSF, true, PostInGlobal::ERP, '');

            //Update Employer
            if blnPaysNssf then
                curTransAmount := round(IanGetNSSFAmount(curGrossPay), 0.1, '=');
            fnUpdateEmployerDeductions(strEmpCode, 'NSSF',
                     'EMP', TGroupOrder, TSubGroupOrder, '', curTransAmount, 0, intMonth, intYear,
                      '', '', SelectedPeriod, NSSFEMPyer, NSSFEMPyee);


            curTransAmount := 0;
            //************************************************************************************************************************************
            //ian commented to use the old code
            /*                                                           //NEW NSSF CODE HERE
            //Get the N.S.S.F amount for the month GBT
             curNssf_Base_Amount :=0;
             IF intNSSF_BasedOn =intNSSF_BasedOn::Gross THEN //>NSSF calculation can be based on:
                     curNssf_Base_Amount := curGrossPay;
             IF intNSSF_BasedOn = intNSSF_BasedOn::Basic THEN
                    curNssf_Base_Amount := curBasicPay;

             //Get the NSSF amount
             IF blnPaysNssf THEN
              curNSSF:=fnGetEmployerNSSF(curNssf_Base_Amount);
              curTransAmount := curNSSF;
             strTransDescription := 'N.S.S.F';
             TGroup := 'STATUTORIES'; TGroupOrder := 7; TSubGroupOrder := 1;
             fnUpdatePeriodTrans (strEmpCode, 'NSSF', TGroup, TGroupOrder, TSubGroupOrder,
             strTransDescription, curTransAmount, 0, intMonth, intYear,'','',SelectedPeriod,Dept,NSSFEMPyee,
             JournalPostAs::Credit,JournalPostingType::"G/L Account",'',CoopParameters::NSSF);

            //Update Employer deductions
             IF blnPaysNssf THEN
              curNSSF:=fnGetEmployerNSSF(curNssf_Base_Amount);
              curTransAmount := curNSSF;
              fnUpdateEmployerDeductions(strEmpCode, 'NSSF',
               'EMP', TGroupOrder, TSubGroupOrder,'', curTransAmount, 0, intMonth, intYear,
                prEmployeeTransactions.Membership, prEmployeeTransactions."Reference No",SelectedPeriod);


            //************************************************************************************************************************************
            */



            //Get the Defined contribution to post based on the Max Def contrb allowed   ****************All Defined Contributions not included
            curDefinedContrib := curNSSF; //(curNSSF + curPensionStaff + curNonTaxable) - curMorgageReliefAmount
            curTransAmount := curDefinedContrib;
            //error('%1',curTransAmount);
            strTransDescription := 'Defined Contributions';
            TGroup := 'TAX CALCULATIONS';
            TGroupOrder := 6;
            TSubGroupOrder := 1;
            fnUpdatePeriodTrans(strEmpCode, 'DEFCON', TGroup, TGroupOrder, TSubGroupOrder,
             strTransDescription, curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
             '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", '');

            strTransDescription := 'Taxable Gratuity for current period';
            TaxableGratuity := 0;
            TaxableGratuity := GratuityCalculation.IanGetGratuityForCurrentPeriod(salCard."Basic Pay", Date2DMY(dtOpenPeriod, 2), strEmpCode, dtOpenPeriod);
            curTransAmount := TaxableGratuity;
            TGroup := 'TAX CALCULATIONS';
            TGroupOrder := 6;
            TSubGroupOrder := 1;
            fnUpdatePeriodTrans(strEmpCode, 'GRATP', TGroup, TGroupOrder, TSubGroupOrder,
             strTransDescription, curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
             '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", '');


            strTransDescription := 'Tax on gratuty';
            TaxFromGratuity := 0;
            TaxFromGratuity := GratuityCalculation.IanReturnEvaluatedPayeOnGratuity(strEmpCode, dtOpenPeriod, salCard."Basic Pay");
            curTransAmount := TaxFromGratuity;
            TGroup := 'TAX CALCULATIONS';
            TGroupOrder := 6;
            TSubGroupOrder := 1;
            fnUpdatePeriodTrans(strEmpCode, 'TGRAT', TGroup, TGroupOrder, TSubGroupOrder,
             strTransDescription, curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
             '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", '');

            //Get the Gross taxable amount
            //>GrossTaxable = Gross + Benefits + nValueofQuarters  ******Confirm CurValueofQuaters
            curGrossTaxable := (curGrossPay + curBenefits + curValueOfQuarters + TaxableGratuity) - CurGratuityAMount;

            //>If GrossTaxable = 0 Then TheDefinedToPost = 0
            if curGrossTaxable = 0 then curDefinedContrib := 0;



            //Added for auto relief calculation
            HREmp2.Get(strEmpCode);
            if ((curGrossPay - curNSSF) <= currMinRelief) then begin
                blnGetsPAYERelief := false;
            end else begin
                blnGetsPAYERelief := true;
                //If employee is marked on salary card as not entitle to personal relief
                PRSalCard_2.Reset();
                if PRSalCard_2.Get(strEmpCode) then begin
                    if PRSalCard_2."Stop Relief" or HREmp2.Disabled then blnGetsPAYERelief := false;
                end;

            end;

            // HREmp2.GET(strEmpCode);
            // IF HREmp2.Disabled THEN
            //  IF curGrossPay>curDisabledLimit THEN
            Prsalary.Get(strEmpCode);
            blnGetsPAYERelief := Prsalary."Pays PAYE";
            HREmp2.Get(strEmpCode);

            if (HREmp2.Disabled) then begin
                if curGrossPay > curDisabledLimit then
                    blnGetsPAYERelief := true
                else
                    blnGetsPAYERelief := false;
            end;

            blnsIsSecondaryEmployee := false;
            if HREmployee.Get(strEmpCode) then
                if HREmployee."Nature Of Employment" in [HREmployee."Nature Of Employment"::Secondary] then
                    blnsIsSecondaryEmployee := true;
            if blnsIsSecondaryEmployee then
                blnGetsPAYERelief := false;

            Prsalary.Get(strEmpCode);

            if blnGetsPAYERelief then begin
                curReliefPersonal := curReliefPersonal + curUnusedRelief; //*****Get curUnusedRelief
                curTransAmount := curReliefPersonal;
                strTransDescription := 'Personal Relief';
                TGroup := 'TAX CALCULATIONS';
                TGroupOrder := 6;
                TSubGroupOrder := 9;
                fnUpdatePeriodTrans(strEmpCode, 'PSNR', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                 curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                 '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", '');
            end
            else
                curReliefPersonal := 0;

            //+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
            //>Pension Contribution [self] relief
            TaxablePension := 0;
            curPensionStaff := fnGetSpecialTransAmount(strEmpCode, intMonth, intYear,
            SpecialTransType::"Defined Contribution", false);//Self contrib Pension is 1 on [Special Transaction]
            SelfPension := IanGetPensionStaff(strEmpCode) + (IanGetNSSFAmount(curGrossPay) * 2);
            if curPensionStaff > 0 then begin
                if SelfPension >= (curMaxPensionContrib) then begin
                    curTransAmount := Round(curMaxPensionContrib);
                    TaxablePension := SelfPension - curMaxPensionContrib;
                end else
                    curTransAmount := Round(curPensionStaff, 1, '<');
                if SelfPension >= curMaxPensionContrib then
                    SelfPension := Round(curMaxPensionContrib)
                else
                    SelfPension := SelfPension;

                strTransDescription := 'Pension Relief';
                TGroup := 'TAX CALCULATIONS';
                TGroupOrder := 6;
                TSubGroupOrder := 2;
                fnUpdatePeriodTrans(strEmpCode, 'PNSR', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", '');

                strTransDescription := 'Taxable Pension';
                TGroup := 'TAX INFORMATION';
                TGroupOrder := 6;
                TSubGroupOrder := 2;
                fnUpdatePeriodTrans(strEmpCode, 'TPNSR', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                TaxablePension, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", '')
            end;

            //if he PAYS paye only*******************I
            InsuranceCert := false;
            if salCard.Get(strEmpCode) then
                InsuranceCert := salCard."Insurance Certificate?";
            if blnPaysPaye and blnGetsPAYERelief then begin
                //Get Insurance Relief
                curInsuranceReliefAmount := fnGetSpecialTransAmount(strEmpCode, intMonth, intYear,
                    SpecialTransType::"Life Insurance", false); //Insurance is 3 on [Special Transaction]
                if not InsuranceCert then
                    curInsuranceReliefAmount := 0;

                //********************************************************************************************************************************************************
                //Added DW - for employees who have brought the Insurance certificate, they are entitled to Insurance relief, Otherwise NO
                //Place a check mark on the Salary Card to YES
                if (curInsuranceReliefAmount > 0) and (InsuranceCert) then begin //AND (blnInsuranceCertificate)THEN BEGIN
                    curTransAmount := Round(curInsuranceReliefAmount, 0.1, '=');
                    strTransDescription := 'Insurance Relief';
                    TGroup := 'TAX CALCULATIONS';
                    TGroupOrder := 6;
                    TSubGroupOrder := 8;
                    fnUpdatePeriodTrans(strEmpCode, 'INSR', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                    curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                    '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", '');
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
                    '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", '');

                end;

                //>OOI
                curOOI := fnGetSpecialTransAmount(strEmpCode, intMonth, intYear,
                SpecialTransType::"Owner Occupier Interest", false); //Morgage is LAST on [Special Transaction]
                if curOOI > 0 then begin
                    if curOOI <= curOOIMaxMonthlyContrb then
                        curTransAmount := curOOI
                    else
                        curTransAmount := curOOIMaxMonthlyContrb;
                    strTransDescription := 'Owner Occupier Interest';
                    TGroup := 'TAX CALCULATIONS';
                    TGroupOrder := 6;
                    TSubGroupOrder := 3;
                    fnUpdatePeriodTrans(strEmpCode, 'OOI', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                    curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                    '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::ERP, '');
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
                    '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::ERP, '');
                end;

                //Dann
                //Mortage Relief
                curMorgageRelief := fnGetSpecialTransAmount(strEmpCode, intMonth, intYear,
                SpecialTransType::"Mortgage Relief", false);
                if curMorgageRelief > 0 then begin
                    curTransAmount := curMorgageRelief;
                    strTransDescription := 'Mortgage Relief';
                    TGroup := 'TAX CALCULATIONS';
                    TGroupOrder := 6;
                    TSubGroupOrder := 9;
                    fnUpdatePeriodTrans(strEmpCode, 'MORG-RL', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                    curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                    '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", '');

                end;


                //Fringe Benefits and Low interest Benefits
                curFringeBenefit := 0;
                fnCalcFringeBenefit := 0;
                prEmployeeTransactions.Reset();
                prEmployeeTransactions.SetRange("Employee Code", strEmpCode);
                prEmployeeTransactions.SetRange("Payroll Period", SelectedPeriod);
                if prEmployeeTransactions.FindSet then begin
                    repeat
                        if (prTransactionCodes.Get(prEmployeeTransactions."Transaction Code")) and (prTransactionCodes."Fringe Benefit") then begin
                            if prTransactionCodes."Interest Rate" < curLoanMarketRate then begin
                                fnCalcFringeBenefit := (((curLoanMarketRate - prTransactionCodes."Interest Rate")) / 1200)
                                 * prEmployeeTransactions.Balance;
                                curFringeBenefit := curFringeBenefit + fnCalcFringeBenefit;
                            end;
                        end
                    until prEmployeeTransactions.Next = 0;
                end;

                if curFringeBenefit > 0 then begin
                    strTransDescription := 'Loan Benefit Deduction';
                    TGroup := 'TAX CALCULATIONS';
                    TGroupOrder := 6;
                    TSubGroupOrder := 1;
                    fnUpdatePeriodTrans(strEmpCode, 'FRINGE', TGroup, TGroupOrder, TSubGroupOrder,
                                         strTransDescription, Round(curFringeBenefit), 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                                         '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", '');
                end;
                //End Fringe Benefits


                //Enter NonTaxable Amount
                if curNonTaxable > 0 then begin
                    strTransDescription := 'Other Non-Taxable Benefits';
                    TGroup := 'TAX CALCULATIONS';
                    TGroupOrder := 6;
                    TSubGroupOrder := 5;
                    fnUpdatePeriodTrans(strEmpCode, 'NONTAX', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                    curNonTaxable, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                    '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", '');
                end;

            end;

            //++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
            /*
            //>Company pension, Excess pension, Tax on excess pension
            curPensionCompany := fnGetSpecialTransAmount(strEmpCode, intMonth, intYear, SpecialTransType::"Defined Contribution",
            TRUE); //Self contrib Pension is 1 on [Special Transaction]
            IF curPensionCompany > 0 THEN BEGIN
                curTransAmount := curPensionCompany;
                strTransDescription := 'Pension (Company)';
                //Update the Employer deductions table

                curExcessPension:= curPensionCompany - curMaxPensionContrib;
                IF curExcessPension > 0 THEN BEGIN
                    curTransAmount := curExcessPension;
                    strTransDescription := 'Excess Pension';
                    TGroup := 'STATUTORIES'; TGroupOrder := 7; TSubGroupOrder := 5;
                    fnUpdatePeriodTrans (strEmpCode, 'EXCP', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription, curTransAmount, 0,
                     intMonth,intYear,'','',SelectedPeriod,Dept,costc);

                    curTaxOnExcessPension := (curRateTaxExPension / 100) * curExcessPension;
                    curTransAmount := curTaxOnExcessPension;
                    strTransDescription := 'Tax on ExPension';
                    TGroup := 'STATUTORIES'; TGroupOrder := 7; TSubGroupOrder := 6;
                    fnUpdatePeriodTrans (strEmpCode, 'TXEP', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription, curTransAmount, 0,
                     intMonth,intYear,'','',SelectedPeriod,Dept,costc);
                END;
            END;
             */

            //Get the Taxable amount for calculation of PAYE
            //TaxablePay = (GrossTaxable - SalaryArrears) - (TheDefinedToPost + curSelfPensionContrb + MorgageRelief)


            BenifitAmount := 0;

            PRTransCode_2.Reset();
            PRTransCode_2.SetRange(PRTransCode_2."Transaction Type", PRTransCode_2."Transaction Type"::"Company Deduction");
            if PRTransCode_2.Find('-') then begin
                PREmpTrans_2.Reset();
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


            //Add HOSP and MORTGAGE KIM{}
            // MESSAGE(FORMAT(curPensionStaff));

            //ERROR(FORMAT(curPensionStaff));

            if not blnsIsSecondaryEmployee then begin
                if (curPensionStaff + (curNSSF * 2)) > curMaxPensionContrib then begin
                    curTaxablePay := curGrossTaxable - (curSalaryArrears + curMaxPensionContrib + curOOI + curHOSP + curNonTaxable
                                     ) + BenifitAmount + curFringeBenefit + TaxablePension;
                end else
                    curTaxablePay := curGrossTaxable - (curSalaryArrears + curDefinedContrib + curPensionStaff + curOOI + curHOSP + curNonTaxable
                                   + curPensionReliefAmount) + BenifitAmount + curFringeBenefit;//+TaxablePension;//GR
            end else
                curTaxablePay := curGrossPay;

            curTaxablePay := Round(curTaxablePay, 1, '<');
            //Gr
            HREmp2.Reset();
            if HREmp2.Get(strEmpCode) then begin
                if HREmp2.Disabled then begin
                    if curTaxablePay >= curDisabledLimit then
                        curTaxablePay := (curTaxablePay - curDisabledLimit)
                    else
                        curTaxablePay := 0;
                end;
            end;

            curTransAmount := curTaxablePay;
            strTransDescription := 'Taxable Pay';
            TGroup := 'TAX CALCULATIONS';
            TGroupOrder := 6;
            TSubGroupOrder := 6;
            fnUpdatePeriodTrans(strEmpCode, 'TXBP', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
            curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
            '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", '');


            //Get the Tax charged for the month
            //Added for auto relief calculation
            if (curGrossPay - curNSSF) <= currMinRelief then begin
                blnPaysPaye := false;
            end else begin
                blnPaysPaye := true;
            end;
            if blnPaysPaye then begin
                //Added:: Dann.... Special tax for disabled employee
                HREmp2.Reset();
                if HREmp2.Get(strEmpCode) then begin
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
                    '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", '');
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
                    '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", '');
                end;
            end;


            //Get the N.H.I.F amount for the month GBT
            curNhif_Base_Amount := 0;

            if intNHIF_BasedOn = intNHIF_BasedOn::Gross then //>NHIF calculation can be based on:
                curNhif_Base_Amount := curGrossPay;
            if intNHIF_BasedOn = intNHIF_BasedOn::Basic then
                curNhif_Base_Amount := curBasicPay;
            if intNHIF_BasedOn = intNHIF_BasedOn::"Taxable Pay" then
                curNhif_Base_Amount := curTaxablePay;



            if blnPaysNhif then begin
                curNHIF := fnGetEmployeeNHIF(curNhif_Base_Amount);
                curTransAmount := curNHIF;
                strTransDescription := 'N.H.I.F';
                TGroup := 'STATUTORIES';
                TGroupOrder := 7;
                TSubGroupOrder := 2;
                fnUpdatePeriodTrans(strEmpCode, 'NHIF', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                 curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                 NHIFEMPyee, JournalPostAs::Credit, JournalPostingType::"G/L Account", '', CoopParameters::none, true, PostInGlobal::ERP, '');

                CurNHIFRelief := 0;
                if (NHIFReliefEnabled) and (curTaxCharged > 0) then begin
                    CurNHIFRelief := curNHIF * ("NHIFRelief%" / 100);
                    curTransAmount := CurNHIFRelief;
                    strTransDescription := 'N.H.I.F Relief';
                    TGroup := 'TAX CALCULATIONS';
                    TGroupOrder := 6;
                    TSubGroupOrder := 9;
                    fnUpdatePeriodTrans(strEmpCode, 'NHIFREL', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
                     curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
                     '', JournalPostAs::Credit, JournalPostingType::"G/L Account", '', CoopParameters::none, true, PostInGlobal::ERP, '');
                end;
            end;

            if curTaxCharged <= 0 then begin
                curInsuranceReliefAmount := 0;
                curReliefPersonal := 0;
                CurNHIFRelief := 0;
            end;

            //Get the Net PAYE amount to post for the month
            PRSalCard.Get(strEmpCode);
            InsuranceCert := PRSalCard."Insurance Certificate?";
            if (curReliefPersonal + curInsuranceReliefAmount + CurNHIFRelief) > curMaximumRelief then begin
                curPAYE := curTaxCharged + TaxFromGratuity - curMaximumRelief;//-curReliefPersonal;//hosea
            end else begin
                //******************************************************************************************************************************************
                //Added DW: Only for Employees who have brought their insurance Certificate are entitled to Insurance Relief Otherwise NO
                //Place a check mark on the Salary Card to YES
                if (InsuranceCert) then begin
                    curPAYE := curTaxCharged + TaxFromGratuity - (curReliefPersonal + curInsuranceReliefAmount + curMorgageRelief + CurNHIFRelief);
                end else begin
                    curPAYE := curTaxCharged + TaxFromGratuity - (curReliefPersonal + curMorgageRelief + CurNHIFRelief);
                end;
                //******************************************************************************************************************************************
            end;


            //Added for auto PAYE calculation
            if (curGrossPay - curNSSF) <= currMinRelief then begin
                blnPaysPaye := false;
            end else begin
                blnPaysPaye := true;
            end;


            //IF strEmpCode='50011' THEN curPAYE-=264.0 ;
            if strEmpCode = '61041' then curPAYE -= 323.8;
            if strEmpCode = '50011' then curPAYE -= 264;
            if strEmpCode = '50258' then curPAYE -= 264;
            if strEmpCode = '50442' then curPAYE -= 324;
            if strEmpCode = '50614' then curPAYE -= 1824;
            if strEmpCode = '51289' then curPAYE -= 323.9;
            if strEmpCode = '51876' then curPAYE -= 1824;
            if strEmpCode = '51919' then curPAYE += 255.1;
            if strEmpCode = '51948' then curPAYE += 255.2;
            if strEmpCode = '50196' then curPAYE += 276;
            if strEmpCode = '50855' then curPAYE += 255;
            if strEmpCode = '50855' then curPAYE -= 255.0;
            if strEmpCode = '51919' then curPAYE -= 255.0;




            curPAYE := Round(curPAYE, 0.1, '=');


            //P.A.Y.for Board members
            HREmployee.Reset();
            HREmployee.SetRange(HREmployee."No.", strEmpCode);
            HREmployee.SetRange(HREmployee."Nature Of Employment", HREmployee."Nature Of Employment"::Board);
            if HREmployee.Find('-') then
                curPAYE := curBasicPay * 0.3
            else
                // MESSAGE(FORMAT(curBasicPay));

                if not blnPaysPaye then curPAYE := 0; //Get statutory Exemption for the staff. If exempted from tax, set PAYE=0
            curTransAmount := curPAYE;
            if curPAYE < 0 then curTransAmount := 0;
            strTransDescription := 'P.A.Y.E';
            TGroup := 'STATUTORIES';
            TGroupOrder := 7;
            TSubGroupOrder := 3;
            fnUpdatePeriodTrans(strEmpCode, 'PAYE', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
             curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
             TaxAccount, JournalPostAs::Credit, JournalPostingType::"G/L Account", '', CoopParameters::none, true, PostInGlobal::ERP, '');
        end;

        //Deductions: get all deductions for the month
        //Loans: calc loan deduction amount, interest, fringe benefit (employer deduction), loan balance
        //>Balance = (Openning Bal + Deduction)...//Increasing balance
        //>Balance = (Openning Bal - Deduction)...//Reducing balance
        //>NB: some transactions (e.g Sacco shares) can be made by cheque or cash. Allow user to edit the outstanding balance



        //National Housing fund
        NHF_BaseAmount := 0;

        if intNHF_BasedOn = intNHF_BasedOn::Gross then //>NHF calculation can be based on:
            NHF_BaseAmount := curGrossPay;
        if intNHF_BasedOn = intNHF_BasedOn::Basic then
            NHF_BaseAmount := curBasicPay;
        if intNHF_BasedOn = intNHF_BasedOn::"Taxable Pay" then
            NHF_BaseAmount := curTaxablePay;



        if NHF_Enabled then begin
            curNHFAmount := NHFPercentage / 100 * NHF_BaseAmount;
            curTransAmount := curNHFAmount;
            strTransDescription := 'National Housing Fund';
            TGroup := 'STATUTORIES';
            TGroupOrder := 7;
            TSubGroupOrder := 2;
            fnUpdatePeriodTrans(strEmpCode, 'NHF', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
             curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
             "NHF Account", JournalPostAs::Credit, JournalPostingType::"G/L Account", '', CoopParameters::none, true, PostInGlobal::ERP, '');
        end;
        //National housing fund


        //Calculate company deductions
        prEmployeeTransactions.Reset();
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Employee Code", strEmpCode);
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Month", intMonth);
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Year", intYear);
        prEmployeeTransactions.SetRange(prEmployeeTransactions.Stopped, false);
        if prEmployeeTransactions.Find('-') then begin
            curTotalDeductions := 0;
            repeat
                prTransactionCodes.Reset();
                prTransactionCodes.SetRange(prTransactionCodes."Transaction Code", prEmployeeTransactions."Transaction Code");
                prTransactionCodes.SetRange(prTransactionCodes."Transaction Type", prTransactionCodes."Transaction Type"::"Company Deduction");
                if prTransactionCodes.Find('-') then begin
                    curTransAmount := 0;
                    curTransBalance := 0;
                    strTransDescription := '';
                    strExtractedFrml := '';
                    strTransDescription := prTransactionCodes."Transaction Name";
                    JournalAc := prTransactionCodes."GL Account";
                    if prTransactionCodes."Is Formula" then begin
                        strExtractedFrml := fnPureFormula(strEmpCode, intMonth, intYear, prTransactionCodes.Formula, false, prEmployeeTransactions."Transaction Code");
                        curTransAmount := fnFormulaResult(strExtractedFrml); //Get the calculated amount
                        prEmployeeTransactions.Amount := round(curTransAmount, 0.1, '=');
                        prEmployeeTransactions.Modify(true);
                    end else begin
                        curTransAmount := prEmployeeTransactions.Amount;
                    end;
                    if prTransactionCodes."Has Upper Limit" then begin
                        prTransactionCodes.TestField("Upper Limit");
                        if curTransAmount >= prTransactionCodes."Upper Limit" then
                            curTransAmount := curTransAmount
                        else
                            curTransAmount := prTransactionCodes."Upper Limit";
                    end;
                    prEmployeeTransactions.Amount := curTransAmount;
                    prEmployeeTransactions.Modify(true);

                    if prTransactionCodes."Balance Type" = prTransactionCodes."Balance Type"::None then
                        curTransBalance := 0;
                    if prTransactionCodes."Balance Type" = prTransactionCodes."Balance Type"::Increasing then
                        curTransBalance := prEmployeeTransactions.Balance + curTransAmount;
                    if prTransactionCodes."Balance Type" = prTransactionCodes."Balance Type"::Reducing then
                        curTransBalance := prEmployeeTransactions.Balance - curTransAmount;

                    TGroup := 'EMPLOYER';
                    TGroupOrder := 8;
                    TSubGroupOrder := 0;
                    fnUpdatePeriodTrans(strEmpCode, prEmployeeTransactions."Transaction Code", TGroup, TGroupOrder, TSubGroupOrder,
                     strTransDescription, curTransAmount, curTransBalance, intMonth,
                     intYear, prEmployeeTransactions.Membership, prEmployeeTransactions."Reference No", SelectedPeriod, Dept,
                     JournalAc, JournalPostAs::Credit, JournalPostingType, prEmployeeTransactions."Loan Number",
                     prTransactionCodes."coop parameters", true, PostInGlobal::ERP, '');
                end;
            until prEmployeeTransactions.Next = 0;
        end;
        //Calculate Company Deductions Korir

        prEmployeeTransactions.Reset();
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Employee Code", strEmpCode);
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Month", intMonth);
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Year", intYear);
        prEmployeeTransactions.SetRange("Payroll Period", SelectedPeriod);
        prEmployeeTransactions.SetRange(prEmployeeTransactions.Stopped, false);
        if prEmployeeTransactions.Find('-') then begin
            curTotalDeductions := 0;
            repeat


                prTransactionCodes.Reset();
                prTransactionCodes.SetRange(prTransactionCodes."Transaction Code", prEmployeeTransactions."Transaction Code");
                prTransactionCodes.SetRange(prTransactionCodes."Transaction Type", prTransactionCodes."Transaction Type"::Deduction);
                if prTransactionCodes.Find('-') then begin
                    curTransAmount := 0;
                    curTransBalance := 0;
                    strTransDescription := '';
                    strExtractedFrml := '';

                    if prTransactionCodes."Is Formula" then begin
                        strExtractedFrml := fnPureFormula(strEmpCode, intMonth, intYear, prTransactionCodes.Formula, false, prEmployeeTransactions."Transaction Code");
                        curTransAmount := fnFormulaResult(strExtractedFrml); //Get the calculated amount
                        prEmployeeTransactions.Amount := Round(curTransAmount, 0.1, '=');
                        prEmployeeTransactions.Modify(true);
                    end else begin
                        curTransAmount := prEmployeeTransactions.Amount;
                    end;

                    if prTransactionCodes."coop parameters" in [prTransactionCodes."coop parameters"::"loan Interest"] then begin
                        curTransAmount := fnCalcLoanInterest(strEmpCode, PRTransCode."Transaction Code", prTransactionCodes."Interest Rate",
                                        prTransactionCodes."Repayment Method", IanGetLoanAmount(prTransactionCodes."Transaction Code", strEmpCode),
                                        IanGetLoanAmount(prTransactionCodes."Transaction Code", strEmpCode), dtOpenPeriod);
                        prEmployeeTransactions.Amount := curTransAmount;
                        prEmployeeTransactions.Modify(true);
                    end;

                    if prTransactionCodes."Special Transactions" in [prTransactionCodes."Special Transactions"::"Imprest Recovery"] then
                        prEmployeeTransactions.TestField("Imprest No");

                    //**************************If "deduct Premium" is not ticked and the type is insurance- Dennis*****
                    if (prTransactionCodes."Special Transactions" = prTransactionCodes."Special Transactions"::"Life Insurance")
                      and (prTransactionCodes."Deduct Premium" = false) then begin
                        curTransAmount := 0;
                    end;

                    //**************************If "deduct Premium" is not ticked and the type is mortgage- Dennis*****
                    if (prTransactionCodes."Special Transactions" in [prTransactionCodes."Special Transactions"::Mortgage, prTransactionCodes."Special Transactions"::"Owner Occupier Interest"])
                     and (prTransactionCodes."Deduct Mortgage" = false) then begin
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
                        ////Customer.Reset();
                        // HrEmployee.GET(strEmpCode);
                        //   {
                        //Customer
                        if prTransactionCodes.Subledger = prTransactionCodes.Subledger::Customer then begin

                            //HrEmployee.GET(strEmpCode);
                            Customer.Reset();
                            Customer.SetRange(Customer."No.", strEmpCode);
                            if Customer.Find('-') then begin
                                JournalAc := strEmpCode;
                                JournalPostingType := JournalPostingType::Customer;
                            end;
                        end;

                        //FOR VENDOR
                        //***********************************
                        if prTransactionCodes.Subledger = prTransactionCodes.Subledger::Vendor then begin
                            HREmployes.Reset();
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
                                curTransBalance := prEmployeeTransactions.Balance - curTransAmount;
                            end
                    end;

                    curTotalDeductions := curTotalDeductions + curTransAmount; //Sum-up all the deductions
                    curTransAmount := curTransAmount;
                    curTransBalance := curTransBalance;
                    strTransDescription := prTransactionCodes."Transaction Name";

                    TGroup := 'DEDUCTIONS';
                    TGroupOrder := 8;
                    TSubGroupOrder := 0;
                    fnUpdatePeriodTrans(strEmpCode, prEmployeeTransactions."Transaction Code", TGroup, TGroupOrder, TSubGroupOrder,
                     strTransDescription, curTransAmount, curTransBalance, intMonth,
                     intYear, prEmployeeTransactions.Membership, prEmployeeTransactions."Reference No", SelectedPeriod, Dept,
                     JournalAc, JournalPostAs::Credit, JournalPostingType, prEmployeeTransactions."Loan Number",
                     prTransactionCodes."coop parameters", true, PostInGlobal::ERP, prEmployeeTransactions."Imprest No");


                    //Create Employer Deduction
                    if (prTransactionCodes."Employer Deduction") or (prTransactionCodes."Include Employer Deduction") then begin
                        if prTransactionCodes."Is Formula for employer" <> '' then begin
                            strExtractedFrml := fnPureFormula(strEmpCode, intMonth, intYear, prTransactionCodes."Is Formula for employer", false, prEmployeeTransactions."Transaction Code");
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
                              prTransactionCodes."GL Account");

                        //Added Dann
                        //Update Balance on PR Period Transaction Table with Pension Contributed from Employer
                        /*PRPeriodTrans.Reset();
                        PRPeriodTrans.SETRANGE(PRPeriodTrans."Employee Code",strEmpCode);
                        PRPeriodTrans.SETRANGE(PRPeriodTrans."Transaction Code",prEmployeeTransactions."Transaction Code");
                        PRPeriodTrans.SETRANGE(PRPeriodTrans."Payroll Period",SelectedPeriod);
                        IF PRPeriodTrans.FIND('-') THEN
                        BEGIN
                           IF PRPeriodTrans.Balance <> 0 THEN PRPeriodTrans.Balance += curTransAmount;
                           PRPeriodTrans.MODIFY;
                        END;*/
                        //Added Dann

                    end;
                end;

            until prEmployeeTransactions.Next = 0;
            //GET TOTAL DEDUCTIONS
            curTransBalance := 0;
            strTransCode := 'TOT-DED';
            strTransDescription := 'TOTAL DEDUCTION';
            TGroup := 'DEDUCTIONS';
            TGroupOrder := 8;
            TSubGroupOrder := 9;
            fnUpdatePeriodTrans(strEmpCode, strTransCode, TGroup, TGroupOrder, TSubGroupOrder,
              strTransDescription, curTotalDeductions, curTransBalance, intMonth, intYear,
              prEmployeeTransactions.Membership, prEmployeeTransactions."Reference No", SelectedPeriod, Dept,
              '', JournalPostAs::Credit, JournalPostingType::" ", '', CoopParameters::none, false, PostInGlobal::" ", '');

            //END GET TOTAL DEDUCTIONS
        end;

        // RONO
        PRPeriodTrans.Reset();
        PRPeriodTrans.SetRange(PRPeriodTrans."Employee Code", strEmpCode);
        PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Code", 'DEDUCTIONS');
        PRPeriodTrans.SetRange(PRPeriodTrans."Payroll Period", SelectedPeriod);
        if PRPeriodTrans.Find('-') then begin

            repeat
                IansTotalDeduction := PRPeriodTrans.Amount;

            until PRPeriodTrans.Next = 0;
        end;
        //RONO


        //Net Pay: calculate the Net pay for the month in the following manner:
        //>Nett = Gross - (xNssfAmount + curMyNhifAmt + PAYE + PayeArrears + prTotDeductions)
        //...Tot Deductions also include (SumLoan + SumInterest)
        curNetPay := 0;
        curNetPay := curGrossPay - (curNSSF + curNHIF + curNHFAmount + curPAYE + curPayeArrears + curTotalDeductions);//-curIncludeinNet;
                                                                                                                      //curNetPay:=curNetPay+curIncludeinNet;
                                                                                                                      //>Nett = Nett - curExcessPension
                                                                                                                      //...Excess pension is only used for tax. Staff is not paid the amount hence substract it
        curNetPay := curNetPay; //- curExcessPension
                                //>Nett = Nett - cSumEmployerDeductions
                                //...Employer Deductions are used for reporting as cost to company BUT dont affect Net pay
                                //curNetPay := curNetPay - curTotCompanyDed; //******Get Company Deduction*****
        curTransAmount := 0;
        if curGrossPay = curTotalDeductions then
            curNetPay := 0;
        curNetRnd_Effect := curNetPay - Round(curNetPay);
        curNetPay := Round(curNetPay, 0.1, '='); //Check here
        curTransAmount := curNetPay;
        strTransDescription := 'Net Pay';
        TGroup := 'NET PAY';
        TGroupOrder := 9;
        TSubGroupOrder := 0;
        HREmp2.Get(strEmpCode);
        PRSalCard.Get(strEmpCode);
        //  IF (1/3*PRSalCard."Basic Pay">curNetPay) AND (PRSalCard."Basic Pay">0) THEN
        //    IF NOT HREmp2."Flout 1/3 Rule" THEN
        //      ERROR('Employee No %1 violates 1/3 rule',strEmpCode);

        fnUpdatePeriodTrans(strEmpCode, 'NPAY', TGroup, TGroupOrder, TSubGroupOrder, strTransDescription,
        curTransAmount, 0, intMonth, intYear, '', '', SelectedPeriod, Dept,
        PayablesAcc, JournalPostAs::Credit, JournalPostingType::"G/L Account", '', CoopParameters::none, true, PostInGlobal::ERP, '');

        fnUpdateP9Table(strEmpCode, curBasicPay, curTotAllowances, 0, 0, curDefinedContrib, curOOI, curGrossPay, curTaxablePay, curTaxCharged,
                        curInsuranceReliefAmount, curReliefPersonal, curPAYE, curNSSF, curNHIF, curTotalDeductions, curNetPay, SelectedPeriod, curPensionStaff);

    end;

    procedure fnBasicPayProrated(strEmpCode: Code[20]; Month: Integer; Year: Integer; BasicSalary: Decimal; DaysWorked: Integer; DaysInMonth: Integer) ProratedAmt: Decimal
    begin
        ProratedAmt := Round((DaysWorked / 22) * BasicSalary, 1, '<');
    end;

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
        FirstDay := CalcDate('-CM', TodayDate);
        LastDate := CalcDate('CM', FirstDay);

        DaysInMonth := Date2DMY(CalcDate('CM', dtDate), 1);

        /*SysDate.Reset();
        SysDate.SETRANGE(SysDate."Period Type",SysDate."Period Type"::Date);
        SysDate.SETRANGE(SysDate."Period Start",FirstDay,LastDate);
        SysDate.SETFILTER(SysDate."Period No.",'1..7');
        IF SysDate.FIND('-') THEN
           DaysInMonth:=SysDate.COUNT;*/

    end;

    procedure fnUpdatePeriodTrans(EmpCode: Code[20]; TCode: Code[20]; TGroup: Code[20]; GroupOrder: Integer; SubGroupOrder: Integer; Description: Text[50]; curAmount: Decimal; curBalance: Decimal; Month: Integer; Year: Integer; mMembership: Text[30]; ReferenceNo: Text[30]; dtOpenPeriod: Date; Department: Code[50]; JournalAC: Code[20]; PostAs: Option " ",Debit,Credit; JournalACType: Option " ","G/L Account",Customer,Vendor; LoanNo: Code[50]; CoopParam: Option "none",shares,loan,"loan Interest","Emergency loan","Emergency loan Interest","School Fees loan","School Fees loan Interest",Welfare,Pension; PostToJournal: Boolean; PostIn: Option " ",ERP,CBS; ImprestNo: Code[50])
    var
        PRPeriodTransactions: Record "Payroll Period Transaction";
        curNetPay_2: Decimal;
        EmployeeLocal: Record Employee;
        PayrollTransactionCodeLocal: Record "Payroll Transaction Code";
        PaymentSuspended: Boolean;
        AmountHeld: Decimal;
        BPayHeld: Decimal;
        ReasonForHold: Text;
    begin
        if curAmount = 0 then exit;

        PaymentSuspended := false;
        AmountHeld := 0;
        BPayHeld := 0;
        //Determine if payment is suspended
        if EmployeeLocal.Get(EmpCode) then
            PaymentSuspended := EmployeeLocal."Suspend Pay";


        if (curAmount = 0) and (AmountHeld = 0) then
            exit;
        //Determine if payment is suspended        
        PRPeriodTransactions.Init;
        PRPeriodTransactions."Employee Code" := EmpCode;
        PRPeriodTransactions.Validate("Employee Code");
        PRPeriodTransactions."Transaction Code" := TCode;
        PRPeriodTransactions."Group Text" := TGroup;
        PRPeriodTransactions."Transaction Name" := Description;
        PRPeriodTransactions.Amount := curAmount;
        PRPeriodTransactions.Balance := curBalance;
        PRPeriodTransactions."Original Amount" := PRPeriodTransactions.Balance;
        PRPeriodTransactions."Group Order" := GroupOrder;
        PRPeriodTransactions."Sub Group Order" := SubGroupOrder;
        PRPeriodTransactions.Membership := mMembership;
        PRPeriodTransactions."Reference No" := ReferenceNo;
        PRPeriodTransactions."Period Month" := Month;
        PRPeriodTransactions."Period Year" := Year;
        PRPeriodTransactions."Payroll Period" := dtOpenPeriod;
        PRPeriodTransactions."Department Code" := Department;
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
        PRPeriodTransactions."Imprest No" := ImprestNo;
        if PayrollTransactionCodeLocal.Get(PRPeriodTransactions."Transaction Code") then
            if PayrollTransactionCodeLocal."Special Transactions" in [PayrollTransactionCodeLocal."Special Transactions"::"Imprest Recovery"] then
                PRPeriodTransactions.Subledger := PRPeriodTransactions.Subledger::Employee;
        if TGroup = 'EMPLOYER' then
            PRPeriodTransactions."Company Deduction" := true;
        PRTransCode.Reset();
        PRTransCode.SetRange(PRTransCode."Transaction Code", TCode);
        if PRTransCode.Find('-') then begin
            PRPeriodTransactions."Transaction Type" := PRTransCode."Transaction Type";
        end;

        PRPeriodTransactions.Insert;
        //Update the prEmployee Transactions  with the Amount
        fnUpdateEmployeeTrans(PRPeriodTransactions."Employee Code",
        PRPeriodTransactions."Transaction Code", PRPeriodTransactions.Amount, PRPeriodTransactions."Period Month",
        PRPeriodTransactions."Period Year", PRPeriodTransactions."Payroll Period");
    end;

    procedure fnGetSpecialTransAmount(strEmpCode: Code[20]; intMonth: Integer; intYear: Integer; intSpecTransID: Option Ignore,"Defined Contribution","Home Ownership Savings Plan","Life Insurance","Owner Occupier Interest","Prescribed Benefit","Salary Arrears","Staff Loan","Value of Quarters",Mortgage,Pension,"Mortgage Relief"; blnCompDedc: Boolean) SpecialTransAmount: Decimal
    var
        prEmployeeTransactions: Record "Payroll Employee Transaction";
        prTransactionCodes: Record "Payroll Transaction Code";
        strExtractedFrml: Text[250];
        MortgageInterest: Decimal;
        MortgageRelief: Decimal;
    begin
        SpecialTransAmount := 0;
        prTransactionCodes.Reset();
        prTransactionCodes.SetRange(prTransactionCodes."Special Transactions", intSpecTransID);
        if prTransactionCodes.Find('-') then begin
            repeat
                prEmployeeTransactions.Reset();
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
                                strExtractedFrml := fnPureFormula(strEmpCode, intMonth, intYear, prTransactionCodes.Formula, false, prEmployeeTransactions."Transaction Code");
                                SpecialTransAmount += SpecialTransAmount + (fnFormulaResult(strExtractedFrml)); //Get the calculated amount for the Special Transaction
                            end else
                                SpecialTransAmount += prEmployeeTransactions.Amount;

                        intSpecTransID::"Life Insurance":
                            begin
                                SpecialTransAmount += ((curReliefInsurance / 100) * prEmployeeTransactions.Amount);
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
                                SpecialTransAmount := SpecialTransAmount + curReliefMorgage;

                                if SpecialTransAmount > curReliefMorgage then begin
                                    SpecialTransAmount := curReliefMorgage
                                end;
                            end;

                        //Dann
                        intSpecTransID::"Mortgage Relief":
                            begin
                                //Intrest = 6%/12 * Curr Balance
                                MortgageInterest := (0.06 / 12) * prEmployeeTransactions."Original Amount";

                                if MortgageInterest < curReliefMorgage then begin
                                    MortgageRelief := 0.3 * MortgageInterest;
                                end;

                                if MortgageInterest > curReliefMorgage then begin
                                    MortgageRelief := 0.3 * curReliefMorgage;
                                end;

                                SpecialTransAmount := MortgageRelief;
                            end;
                    //Dann

                    end;
                end;
            until prTransactionCodes.Next = 0;
        end;

    end;

    procedure fnGetEmployeePaye(curTaxablePay: Decimal; IsSecondaryEmployee: Boolean) PAYE: Decimal
    var
        prPAYE: Record "Payroll PAYE";
        curTempAmount: Decimal;
        KeepCount: Integer;
    begin
        KeepCount := 0;
        if not IsSecondaryEmployee then begin
            prPAYE.Reset();
            if prPAYE.FindFirst() then begin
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
            PAYE := curTaxablePay * (SecondaryTaxPercentage / 100);
    end;

    procedure fnGetEmployeeNHIF(curBaseAmount: Decimal) NHIF: Decimal
    var
        prNHIF: Record "Payroll NHIF";
    begin
        prNHIF.Reset();
        prNHIF.SetCurrentKey(prNHIF."Tier Code");
        if prNHIF.FindFirst() then begin
            repeat
                if ((curBaseAmount >= prNHIF."Lower Limit") and (curBaseAmount <= prNHIF."Upper Limit")) then
                    NHIF := prNHIF.Amount;
            until prNHIF.Next = 0;
        end;
    end;

    procedure fnPureFormula(strEmpCode: Code[20]; intMonth: Integer; intYear: Integer; strFormula: Text[250]; IsActingAllowance: Boolean; EmpTransCode: Code[30]) Formula: Text[250]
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
                TransCodeAmount := fnGetTransAmount(strEmpCode, TransCode, intMonth, intYear, IsActingAllowance, EmpTransCode);
                //ERROR('Format %1',TransCodeAmount);
                //Reset Transcode
                TransCode := '';
                //Get Final Formula
                FinalFormula := FinalFormula + Format(TransCodeAmount);
                //End Get Transcode
            end;
        end;
        Formula := FinalFormula;
    end;

    procedure fnGetTransAmount(strEmpCode: Code[20]; strTransCode: Code[20]; intMonth: Integer; intYear: Integer; IsActingAllowance: Boolean; TransCode: Code[30]): Decimal
    var
        prEmployeeTransactions: Record "Payroll Employee Transaction";
        prPeriodTransactions: Record "Payroll Period Transaction";
    begin
        if not IsActingAllowance then begin
            // prEmployeeTransactions.Reset();
            // prEmployeeTransactions.SETRANGE(prEmployeeTransactions."Employee Code",strEmpCode);
            // prEmployeeTransactions.SETRANGE(prEmployeeTransactions."Transaction Code",strTransCode);
            // prEmployeeTransactions.SETRANGE(prEmployeeTransactions."Period Month",intMonth);
            // prEmployeeTransactions.SETRANGE(prEmployeeTransactions."Period Year",intYear); //Added DW to not process Stopped Transactions
            // IF prEmployeeTransactions.FindFirst() then
            //  TransAmount:=prEmployeeTransactions.Balance;

            prPeriodTransactions.Reset();
            prPeriodTransactions.SetRange(prPeriodTransactions."Employee Code", strEmpCode);
            prPeriodTransactions.SetRange(prPeriodTransactions."Transaction Code", strTransCode);
            prPeriodTransactions.SetRange(prPeriodTransactions."Period Month", intMonth);
            prPeriodTransactions.SetRange(prPeriodTransactions."Period Year", intYear);
            if prPeriodTransactions.FindFirst() then
                exit(prPeriodTransactions.Amount);
        end;

        if IsActingAllowance then begin
            prEmployeeTransactions.Reset();
            prEmployeeTransactions.SetRange(prEmployeeTransactions."Employee Code", strEmpCode);
            prEmployeeTransactions.SetRange(prEmployeeTransactions."Transaction Code", TransCode);
            prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Month", intMonth);
            prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Year", intYear); //Added DW to not process Stopped Transactions
            if prEmployeeTransactions.FindFirst() then
                exit(IanGetBasicPay(prEmployeeTransactions.Grade, prEmployeeTransactions.Pointer));
        end;
    end;

    procedure fnFormulaResult(strFormula: Text[250]) Results: Decimal
    var
        AccSchedLine: Record "Acc. Schedule Line";
        ColumnLayout: Record "Column Layout";
        CalcAddCurr: Boolean;
        AccSchedMgt: Codeunit AccSchedManagement;
    begin
        Results := AccSchedMgt.EvaluateExpression(true, strFormula, AccSchedLine, ColumnLayout, CalcAddCurr);//ian
    end;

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

        prEmployeeTransactions.Reset();
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Month", intMonth);
        prEmployeeTransactions.SetRange(prEmployeeTransactions."Period Year", intYear);
        if prEmployeeTransactions.Find('-') then begin
            repeat
                prTransactionCodes.Reset();
                prTransactionCodes.SetRange(prTransactionCodes."Transaction Code", prEmployeeTransactions."Transaction Code");
                if prTransactionCodes.Find('-') then begin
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
        prPayrollPeriods.Reset();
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
        PRSalCard.Reset();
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

        prPeriodTransactions.Reset();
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
        P9NHIF: Decimal;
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
        P9NHIF := 0;
        P9Deductions := 0;
        P9NetPay := 0;

        prEmployee.Reset();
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
                P9NHIF := 0;
                P9Deductions := 0;
                P9NetPay := 0;

                prPeriodTransactions.Reset();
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
                                    if prPeriodTransactions."Sub Group Order" = 2 then P9NHIF := prPeriodTransactions.Amount; //Nhif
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
                        P9NHIF, P9Deductions, P9NetPay, dtCurPeriod, 0);

            until prEmployee.Next = 0;
        end;
    end;

    procedure fnUpdateP9Table(P9EmployeeCode: Code[20]; P9BasicPay: Decimal; P9Allowances: Decimal; P9Benefits: Decimal; P9ValueOfQuarters: Decimal; P9DefinedContribution: Decimal; P9OwnerOccupierInterest: Decimal; P9GrossPay: Decimal; P9TaxablePay: Decimal; P9TaxCharged: Decimal; P9InsuranceRelief: Decimal; P9TaxRelief: Decimal; P9Paye: Decimal; P9NSSF: Decimal; P9NHIF: Decimal; P9Deductions: Decimal; P9NetPay: Decimal; dtCurrPeriod: Date; P9PensionAmount: Decimal)
    var
        prEmployeeP9Info: Record "Payroll Employee P9 Tax Info";
        intYear: Integer;
        intMonth: Integer;
    begin
        intMonth := Date2DMY(dtCurrPeriod, 2);
        intYear := Date2DMY(dtCurrPeriod, 3);

        prEmployeeP9Info.Reset();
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
        prEmployeeP9Info.NHIF := P9NHIF;
        prEmployeeP9Info.Deductions := P9Deductions;
        prEmployeeP9Info."Net Pay" := P9NetPay;
        prEmployeeP9Info."Period Month" := intMonth;
        prEmployeeP9Info."Period Year" := intYear;
        prEmployeeP9Info."Payroll Period" := dtCurrPeriod;
        prEmployeeP9Info.Pension := P9PensionAmount;
        prEmployeeP9Info.Insert;
    end;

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

        SysDate.Reset();
        SysDate.SetRange(SysDate."Period Type", SysDate."Period Type"::Date);
        if not IsTermination then
            SysDate.SetRange(SysDate."Period Start", dtDate, LastDate)
        else
            SysDate.SetRange(SysDate."Period Start", FirstDay, dtDate);
        SysDate.SetFilter(SysDate."Period No.", '1..5');
        if SysDate.Find('-') then
            DaysWorked := SysDate.Count;
    end;

    procedure fnDisplayFrmlValues(EmpCode: Code[30]; intMonth: Integer; intYear: Integer; Formula: Text[50]) curTransAmount: Decimal
    var
        pureformula: Text[50];
    begin
        pureformula := fnPureFormula(EmpCode, intMonth, intYear, Formula, false, '');
        curTransAmount := fnFormulaResult(pureformula); //Get the calculated amount
        curTransAmount := Round(curTransAmount, 0.01, '>');
    end;

    procedure fnUpdateEmployeeTrans(EmpCode: Code[20]; TransCode: Code[20]; Amount: Decimal; Month: Integer; Year: Integer; PayrollPeriod: Date)
    var
        prEmployeeTrans: Record "Payroll Employee Transaction";
    begin
        /*prEmployeeTrans.Reset();
        prEmployeeTrans.SETRANGE(prEmployeeTrans."Employee Code",EmpCode);
        prEmployeeTrans.SETRANGE(prEmployeeTrans."Transaction Code",TransCode);
        prEmployeeTrans.SETRANGE(prEmployeeTrans."Payroll Period",PayrollPeriod);
        prEmployeeTrans.SETRANGE(prEmployeeTrans."Period Month",Month);
        prEmployeeTrans.SETRANGE(prEmployeeTrans."Period Year",Year);
        IF prEmployeeTrans.FIND('-') THEN BEGIN
          prEmployeeTrans.Balance:=Amount;
          prEmployeeTrans.MODIFY;
        END;*/

    end;

    procedure fnGetOpenPeriod() dtOpenPeriod: Date
    var
        "prPayroll Periods": Record "Payroll Periods";
        intMonth: Integer;
        intYear: Integer;
    begin
        "prPayroll Periods".Reset();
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
                PostingGroup.TestField("Payables Account");
                PostingGroup.TestField("Pension Employer Acc");
                PostingGroup.TestField("Gratuity Account");
                PostingGroup.TestField("NSSF Employee");
                PostingGroup.TestField("NHIF Account");
                if NHF_Enabled then
                    PostingGroup.TestField("National Housing Fund");

                GratuityAccount := PostingGroup."Gratuity Account";
                "NHF Account" := PostingGroup."National Housing Fund";
                TaxAccount := PostingGroup."Income Tax Account";
                salariesAcc := PostingGroup."Salary Account";
                PayablesAcc := PostingGroup."Net Salary Payable";
                NSSFEMPyer := PostingGroup.GetPayablesAccount;
                PensionEMPyer := PostingGroup."Pension Employer Acc";
                NSSFEMPyee := PostingGroup."NSSF Employee";
                NHIFEMPyee := PostingGroup."NHIF Account";
            end;
        end;
        //End Get Payroll Posting Accounts
    end;

    procedure fnGetEmployeeNSSF(curBaseAmount: Decimal) NSSF: Decimal
    var
        prNSSF: Record "Payroll NSSF Tiers";
    begin

        prNSSF.Reset();
        prNSSF.SetCurrentKey(prNSSF.Tier);
        if prNSSF.FindFirst() then begin
            repeat
                if ((curBaseAmount >= prNSSF."Lower Limit") and (curBaseAmount <= prNSSF."Upper Limit")) then
                    NSSF := prNSSF."Tier 1 Employee Deduction" + prNSSF."Tier 2 Employee Deduction";
            until prNSSF.Next = 0;
        end;
    end;

    procedure fnGetEmployerNSSF(curBaseAmount: Decimal) NSSF: Decimal
    var
        prNSSF: Record "Payroll NSSF Tiers";
    begin

        prNSSF.Reset();
        prNSSF.SetCurrentKey(prNSSF.Tier);
        if prNSSF.FindFirst() then begin
            repeat
                if ((curBaseAmount >= prNSSF."Lower Limit") and (curBaseAmount <= prNSSF."Upper Limit")) then
                    NSSF := prNSSF."Tier 1 Employer Contribution" + prNSSF."Tier 2 Employer Contribution";
            until prNSSF.Next = 0;
        end;
    end;

    procedure fnUpdateEmployerDeductions(EmpCode: Code[20]; TCode: Code[20]; TGroup: Code[20]; GroupOrder: Integer; SubGroupOrder: Integer; Description: Text[50]; curAmount: Decimal; curBalance: Decimal; Month: Integer; Year: Integer; mMembership: Text[30]; ReferenceNo: Text[30]; dtOpenPeriod: Date; AccountToDebit: Code[20]; AccountToCredit: Code[20])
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
        prEmployerDeductions.Insert;
    end;

    procedure IanDeletePayrollPeriodTransactions(PayrollPeriodTransaction: Record "Payroll Period Transaction")
    begin
        if PayrollPeriodTransaction.FindSet(true) then
            PayrollPeriodTransaction.DeleteAll;
    end;

    procedure IanDeleteP9Transactions(PayrolP9Transaction: Record "Payroll Employee P9 Tax Info")
    begin
        if PayrolP9Transaction.FindSet(true) then
            PayrolP9Transaction.DeleteAll;
    end;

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
        LnInterest := Round(curLoanInt, 1);
    end;

    local procedure IanCreateLeaveAllowanceEntries(EmpNo: Code[20]; PayPeriod: Date; PayYear: Integer; PayAMount: Decimal)
    var
        LeaveAllowanceLedgerEntries: Record "Leave Allowance Ledger Entries";
    begin
        LeaveAllowanceLedgerEntries.Init;
        LeaveAllowanceLedgerEntries."Employee No" := EmpNo;
        LeaveAllowanceLedgerEntries."Payroll Year" := PayYear;
        LeaveAllowanceLedgerEntries."Payroll Period" := PayPeriod;
        LeaveAllowanceLedgerEntries.Amount := PayAMount;
        if not LeaveAllowanceLedgerEntries.Get(EmpNo, PayYear) then
            LeaveAllowanceLedgerEntries.Insert;
    end;

    local procedure IanCheckLeaveAllowanceEntries(EmpNo: Code[20]; PayPeriod: Date; PayYear: Integer): Boolean
    var
        LeaveAllowanceLedgerEntries: Record "Leave Allowance Ledger Entries";
    begin
        LeaveAllowanceLedgerEntries.Reset();
        LeaveAllowanceLedgerEntries.SetRange("Employee No", EmpNo);
        LeaveAllowanceLedgerEntries.SetRange("Payroll Year", PayYear);
        LeaveAllowanceLedgerEntries.SetFilter("Payroll Period", '<>%1', PayPeriod);
        exit(LeaveAllowanceLedgerEntries.FindFirst);
    end;

    local procedure IanCreateGratuityEntries(EmpNo: Code[20]; PayPeriod: Date; PayYear: Integer; PayAMount: Decimal)
    var
        GratuityLedgerEntries: Record "Gratuity Ledger Entries";
    begin
        GratuityLedgerEntries.Init;
        GratuityLedgerEntries."Employee No" := EmpNo;
        GratuityLedgerEntries."Payroll Year" := PayYear;
        GratuityLedgerEntries."Payroll Period" := PayPeriod;
        GratuityLedgerEntries.Amount := PayAMount;
        if not GratuityLedgerEntries.Get(EmpNo, PayYear) then
            GratuityLedgerEntries.Insert;
    end;

    local procedure IanDeleteGratuityEntries(EmpNo: Code[20]; PayPeriod: Date; PayYear: Integer)
    var
        GratuityLedgerEntries: Record "Gratuity Ledger Entries";
    begin
        if GratuityLedgerEntries.Get(EmpNo, PayYear) then
            GratuityLedgerEntries.Delete;
    end;

    local procedure IanGetBasicPay(Grade: Code[5]; Ponter: Code[5]): Decimal
    var
        SalaryScalePointers: Record "Salary Scale Pointers";
    begin
        if SalaryScalePointers.Get(Grade, Ponter) then
            exit(SalaryScalePointers."Basic Pay")
    end;

    local procedure IanGetLoanAmount(TransCode: Code[20]; EmpNo: Code[20]): Decimal
    var
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
    begin
        PayrollEmployeeTransaction.Reset();
        PayrollEmployeeTransaction.SetRange("Employee Code", EmpNo);
        PayrollEmployeeTransaction.SetRange("Transaction Code", TransCode);
        if PayrollEmployeeTransaction.FindFirst() then
            exit(PayrollEmployeeTransaction.Balance);
    end;

    local procedure IanGetNSSFAmount(GrossPayToUse: Decimal): Decimal
    var
        PayrollNSSFTiers: Record "Payroll NSSF Tiers";
    begin
        PayrollNSSFTiers.Reset();
        PayrollNSSFTiers.findfirst();

        if PayrollNSSFTiers."Upper Limit" * (PayrollNSSFTiers.Percentage / 100) > (PayrollNSSFTiers.Percentage / 100) * GrossPayToUse then
            exit((PayrollNSSFTiers.Percentage / 100) * GrossPayToUse)
        else
            exit(PayrollNSSFTiers."Upper Limit" * (PayrollNSSFTiers.Percentage / 100));
    end;

    local procedure IanGetPensionStaff(EmpNo: Code[20]) TotalAMount: Decimal
    begin
        TotalAMount := 0;
        PREmpTrans_2.Reset();
        PREmpTrans_2.SetRange("Employee Code", EmpNo);
        if PREmpTrans_2.FindSet then begin
            repeat
                if PRTransCode.Get(PREmpTrans_2."Transaction Code") then begin
                    if PRTransCode."Transaction Type" in [PRTransCode."Transaction Type"::Deduction] then
                        if PRTransCode."Special Transactions" in [PRTransCode."Special Transactions"::"Defined Contribution"] then
                            TotalAMount += PREmpTrans_2.Amount;
                end;
            until PREmpTrans_2.Next = 0;
        end;
    end;
}

