report 52203535 P9
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/P9.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = SORTING("No.") WHERE(Status = CONST(Active));
            RequestFilterFields = "No.", Status;
            column(HREmpPR_ContType; "Nature Of Employment")
            {
            }
            column(HREmpPR_FName; "First Name")
            {
            }
            column(HREmpPR_MName; "Middle Name")
            {
            }
            column(HREmpPR_LName; "Last Name")
            {
            }
            column(HREmpPR_PinNo; "KRA Number")
            {
            }
            column(CompInfo_Name; CompanyInfo.Name)
            {
            }
            column(CompInfo_PINNo; CompanyInfo.Picture)
            {
            }
            column(CompanyInfoPicture; CompanyInfo.Picture)
            {
            }
            column(HREmpPR_No; "No.")
            {
            }
            column(PensionContr; PensionContr)
            {
            }
            column(InsuranceRelief; InsuranceRelief)
            {
            }
            column(BasicPay; BasicPay)
            {
            }
            column(SelectedYear; SelectedYear)
            {
            }
            column(BPAY_LessPension; BPAY_LessPension)
            {
            }
            column(TotPensionContr; TotPensionContr)
            {
            }
            dataitem("Payroll Employee P9 Tax Info"; "Payroll Employee P9 Tax Info")
            {
                DataItemLink = "Employee Code" = FIELD("No.");
                DataItemTableView = SORTING("Employee Code", "Payroll Period") ORDER(Ascending);
                PrintOnlyIfDetail = false;
                column(EmployeeCode_PREmployeeP9Info; "Employee Code")
                {
                }
                column(P9Info_EmployeeCode; "Employee Code")
                {
                }
                column(P9Info_PayrollPeriod; "Payroll Period")
                {
                }
                column(P9Info_BasicPay; "Basic Pay")
                {
                }
                column(P9Info_Benefits; Benefits)
                {
                }
                column(P9Info_ValueQuarters; "Value Of Quarters")
                {
                }
                column(P9Info_GrossPay; "Gross Pay")
                {
                }
                column(P9Info_NSSF; NSSF)
                {
                }
                column(P9Info_OwnerOccupier; "Owner Occupier Interest")
                {
                }
                column(P9Info_TaxablePay; "Taxable Pay")
                {
                }
                column(P9Info_TaxCharged; "Tax Charged")
                {
                }
                column(P9Info_TaxRelief; "Tax Relief")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    InsuranceRelief := 0;
                    PensionContr := 0;
                    TotTaxableAllow := 0;
                    BasicPay := 0;
                    BPAY_LessPension := 0;
                    NSSFContribution := 0;
                    TotPensionContr := 0;
                    VolNSSFContribution := 0;
                    fn_PRPeriodTransactions;
                    PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Code", 'D01');
                    if PRPeriodTrans.Find('-') then begin
                        PensionContr := PRPeriodTrans.Amount;
                    end else begin
                        PensionContr := 0;
                    end;


                    PRSalaryCard.Reset();
                    if PRSalaryCard.Get("Employee Code") then begin

                        if PRSalaryCard."Insurance Certificate?" then begin
                            PRTransCodes.Reset();
                            PRTransCodes.SetRange(PRTransCodes."Special Transactions", PRTransCodes."Special Transactions"::"Life Insurance");
                            if PRTransCodes.Find('-') then begin
                                repeat

                                    fn_PRPeriodTransactions;
                                    PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Code", PRTransCodes."Transaction Code");
                                    if PRPeriodTrans.Find('-') then begin
                                        InsuranceRelief += PRPeriodTrans.Amount;
                                        InsuranceRelief := 0.15 * InsuranceRelief;
                                    end;
                                until PRTransCodes.Next = 0;
                            end;
                        end;
                    end;

                    PRTransCodes.Reset();
                    PRTransCodes.SetRange(PRTransCodes."Transaction Type", PRTransCodes."Transaction Type"::Income);
                    PRTransCodes.SetRange(PRTransCodes.Taxable, true);
                    if PRTransCodes.Find('-') then begin
                        repeat
                            fn_PRPeriodTransactions;
                            PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Code", PRTransCodes."Transaction Code");
                            if PRPeriodTrans.Find('-') then begin
                                TotTaxableAllow := TotTaxableAllow + PRPeriodTrans.Amount;
                            end;
                        until PRTransCodes.Next = 0;
                        BasicPay := "Basic Pay" + TotTaxableAllow;

                    end;



                    fn_PRPeriodTransactions;
                    PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Code", 'D49');
                    if PRPeriodTrans.Find('-') then begin
                        VolNSSFContribution := PRPeriodTrans.Amount;
                    end else begin
                        VolNSSFContribution := 0;
                    end;


                    fn_PRPeriodTransactions;
                    PRPeriodTrans.SetRange(PRPeriodTrans."Transaction Code", 'NSSF');
                    if PRPeriodTrans.Find('-') then begin
                        NSSFContribution := PRPeriodTrans.Amount;
                        TotPensionContr := NSSFContribution + PensionContr + VolNSSFContribution;
                    end else begin
                        NSSFContribution := 0;
                    end;

                    BPAY_LessPension := BasicPay - TotPensionContr;
                end;

                trigger OnPreDataItem()
                begin

                    SetRange("Period Year", SelectedYearInteger);
                end;
            }
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Period)
                {
                    field("Select Year"; SelectedYear)
                    {
                    }
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin

        if SelectedYear = SelectedYear::" " then Error(Text001);

        SelectedYearText := Format(SelectedYear);
        Evaluate(SelectedYearInteger, SelectedYearText);


        CompanyInfo.Reset();
        if CompanyInfo.Get then begin
            CompanyInfo.CalcFields(CompanyInfo.Picture);
            CompanyInfo.TestField(CompanyInfo.Name);
            //CompanyInfo.TESTFIELD(CompanyInfo."PIN No");
        end;
    end;

    var
        SelectedYear: Option " ","2013","2014","2015","2016","2017","2018","2019","2020","2021","2022","2023","2024","2025","2026","2027","2028","2029","2030";
        SelectedYearText: Text;
        SelectedYearInteger: Integer;
        CompanyInfo: Record "Company Information";
        Text001: Label 'Please enter Period Year';
        PRPeriodTrans: Record "Payroll Period Transaction";
        PensionContr: Decimal;
        PRTransCodes: Record "Payroll Transaction Code";
        InsuranceRelief: Decimal;
        PRSalaryCard: Record "Payroll Salary Card";
        BasicPay: Decimal;
        TotTaxableAllow: Decimal;
        BPAY_LessPension: Decimal;
        NSSFContribution: Decimal;
        TotPensionContr: Decimal;
        VolNSSFContribution: Decimal;

    procedure fn_PRPeriodTransactions()
    begin
        PRPeriodTrans.Reset();
        PRPeriodTrans.SetRange(PRPeriodTrans."Payroll Period", "Payroll Employee P9 Tax Info"."Payroll Period");
        PRPeriodTrans.SetRange(PRPeriodTrans."Employee Code", "Payroll Employee P9 Tax Info"."Employee Code");
    end;
}

