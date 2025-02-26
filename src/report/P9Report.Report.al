report 52203538 "P9 Report"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/P9 Report.rdlc';

    dataset
    {
        dataitem("Payroll Employee P9 Tax Info"; "Payroll Employee P9 Tax Info")
        {
            DataItemTableView = SORTING("Employee Code", "Payroll Period") ORDER(Ascending);
            PrintOnlyIfDetail = false;
            RequestFilterFields = "Employee Code";
            column(EmployeeCode_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info"."Employee Code")
            {
            }
            column(BasicPay_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info"."Basic Pay")
            {
            }
            column(Allowances_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info".Allowances)
            {
            }
            column(Benefits_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info".Benefits)
            {
            }
            column(ValueOfQuarters_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info"."Value Of Quarters")
            {
            }
            column(DefinedContribution_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info"."Defined Contribution")
            {
            }
            column(OwnerOccupierInterest_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info"."Owner Occupier Interest")
            {
            }
            column(GrossPay_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info"."Gross Pay")
            {
            }
            column(TaxablePay_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info"."Taxable Pay")
            {
            }
            column(TaxCharged_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info"."Tax Charged")
            {
            }
            column(InsuranceRelief_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info"."Insurance Relief")
            {
            }
            column(TaxRelief_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info"."Tax Relief")
            {
            }
            column(PAYE_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info".PAYE)
            {
            }
            column(NSSF_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info".NSSF)
            {
            }
            column(NHIF_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info".NHIF)
            {
            }
            column(Deductions_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info".Deductions)
            {
            }
            column(NetPay_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info"."Net Pay")
            {
            }
            column(PeriodMonth_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info"."Period Month")
            {
            }
            column(PeriodYear_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info"."Period Year")
            {
            }
            column(PayrollPeriod_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info"."Payroll Period")
            {
            }
            column(PeriodFilter_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info"."Period Filter")
            {
            }
            column(Pension_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info".Pension)
            {
            }
            column(HELB_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info".HELB)
            {
            }
            column(PayrollCode_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info"."Payroll Code")
            {
            }
            column(Source_PayrollEmployeeP9TaxInfo; "Payroll Employee P9 Tax Info".Source)
            {
            }
            column(MonthName; MonthName)
            {
            }
            column(SelectedYearText; SelectedYearText)
            {
            }
            column(CompanyInfoPicture; CompanyInfo.Picture)
            {
            }
            column(Retirement_OwnerOccupier; "Retirement+OwnerOccupier")
            {
            }
            column(EmployeeName; EmployeeName)
            {
            }
            column(EmployeePinNo; EmployeePINNo)
            {
            }
            column(EmployerPinNo; EmployerPinNo)
            {
            }

            trigger OnAfterGetRecord()
            begin

                if SelectedYearInteger = 2020 then
                    if "Payroll Employee P9 Tax Info".Source in ["Payroll Employee P9 Tax Info".Source::"Per Diem"] then
                        CurrReport.Skip;

                if 0.3 * "Payroll Employee P9 Tax Info"."Basic Pay" < ("Payroll Employee P9 Tax Info".NSSF + "Payroll Employee P9 Tax Info".Pension) then
                    "Retirement+OwnerOccupier" := 0.3 * "Payroll Employee P9 Tax Info"."Basic Pay" + "Payroll Employee P9 Tax Info"."Owner Occupier Interest"
                else
                    "Retirement+OwnerOccupier" := ("Payroll Employee P9 Tax Info".NSSF + "Payroll Employee P9 Tax Info".Pension) + "Payroll Employee P9 Tax Info"."Owner Occupier Interest";


                EmployeePINNo := '';
                EmployeeName := '';
                if Employee.Get("Payroll Employee P9 Tax Info"."Employee Code") then begin
                    EmployeePINNo := Employee."KRA Number";
                    EmployeeName := Employee."Full Name";
                end;

                if PayrollPeriodTransaction.Get("Payroll Employee P9 Tax Info"."Employee Code", 'NHIFREL', "Payroll Employee P9 Tax Info"."Period Month", "Payroll Employee P9 Tax Info"."Period Year", '', '') then begin
                    "Payroll Employee P9 Tax Info"."Insurance Relief" += PayrollPeriodTransaction.Amount;
                    "Payroll Employee P9 Tax Info".Modify;
                end;


                MonthName := '';

                Date.Reset();
                Date.SetRange("Period Type", Date."Period Type"::Month);
                Date.SetRange("Period No.", "Payroll Employee P9 Tax Info"."Period Month");
                if Date.FindFirst() then
                    MonthName := Date."Period Name";
            end;

            trigger OnPreDataItem()
            begin

                SetRange("Period Year", SelectedYearInteger);
                if "Payroll Employee P9 Tax Info".GetFilter("Payroll Employee P9 Tax Info"."Employee Code") = '' then
                    Error('Employee No. Must have a value');
            end;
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
            EmployerPinNo := CompanyInfo."VAT Registration No.";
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
        "Retirement+OwnerOccupier": Decimal;
        EmployeeName: Text;
        EmployeePINNo: Code[50];
        EmployerPinNo: Code[50];
        Employee: Record Employee;
        Date: Record Date;
        MonthName: Text;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";

    procedure fn_PRPeriodTransactions()
    begin
        PRPeriodTrans.Reset();
        PRPeriodTrans.SetRange(PRPeriodTrans."Payroll Period", "Payroll Employee P9 Tax Info"."Payroll Period");
        PRPeriodTrans.SetRange(PRPeriodTrans."Employee Code", "Payroll Employee P9 Tax Info"."Employee Code");
    end;
}

