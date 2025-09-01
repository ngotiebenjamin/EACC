report 52203635 "Custom P10 Update"
{
    Caption = 'Custom P10 Report';
    UsageCategory = ReportsAndAnalysis;
    DefaultLayout = RDLC;
    ApplicationArea = all;
    RDLCLayout = './ssrs/NewP10Report.rdl';

    dataset
    {
        dataitem(PayrollPeriodTransaction; "Payroll Period Transaction")
        {
            column(No_; PayrollPeriodTransaction."Employee Code") { }
            column(EmployeeName;EmployeeName) { }
            column(ResidencyStatus; ResidencyStatus) { }
            column(Type_of_Employee; "Type of Employee") { }
            column(PWD; PWD) { }
            column(ExemptionCertificateNo; ExemptionCertificateNo) { }
            column(TotalCashPayA; TotalCashPayA) { }
            column(ValueofCarBenefitB; ValueofCarBenefitB) { }
            column(ValueofMealsC; ValueofMealsC) { }
            column(NonCashBenefitsD; NonCashBenefitsD) { }
            column(TypeofHousing; TypeofHousing) { }
            column(HousingBenefitF; HousingBenefitF) { }
            column(OtherBenefitsG; OtherBenefitsG) { }
            column(TotalGrossPayKsh; TotalGrossPayKsh) { }
            column(SHIFundI; SHIFundI) { }
            column(NSSFContJ; NSSFContJ) { }
            column(OtherPensionContK; OtherPensionContK) { }
            column(PostRMFL; PostRMFL) { }
            column(MortageInterest; MortageInterest) { }
            column(HousingLevyN; HousingLevyN) { }
            column(TaxablePayO; TaxablePayO) { }
            column(MonthlyPersonalReliefP; MonthlyPersonalReliefP) { }
            column(InsuranceReliefQ; InsuranceReliefQ) { }
            column(PAYETax; PAYETax) { }
            column(SelfAssessedPAYETax; SelfAssessedPAYETax) { }

            trigger OnPreDataItem()
            var
                myInt: Integer;
            begin
                if EmployeeRec.Get(PayrollPeriodTransaction."Employee Code") then begin
                    EmployeeName := EmployeeRec."Full Name";
                end;
            end;
            trigger OnAfterGetRecord()
            var
                myInt: Integer;
            begin
                ExemptionCertificateNo := '';
                TotalCashPayA := 0;
                ValueofCarBenefitB := 0;
                ValueofMealsC := 0;
                NonCashBenefitsD := 0;
                TypeofHousing := '';
                HousingBenefitF := 0;
                OtherBenefitsG := 0;
                TotalGrossPayKsh := 0;
                SHIFundI := 0;
                NSSFContJ := 0;
                OtherPensionContK := 0;
                PostRMFL := 0;
                MortageInterest := 0;
                HousingLevyN := 0;
                TaxablePayO := 0;
                MonthlyPersonalReliefP := 0;
                InsuranceReliefQ := 0;
                PAYETax := 0;
                SelfAssessedPAYETax := 0;
                ResidencyStatus := '';
                PWD := '';
                // Message('Test 1');
                // Message(Format(PayrollPeriodTransactions."Employee Code"));
                // Message(Format("No."));
                // Message(Format(PayrollPeriodTransactions."Payroll Period"));
                // Message(Format(PayrollPeriod));
                PayrollPeriodTransactions.SetRange("Employee Code", "Employee Code");
                PayrollPeriodTransactions.SetRange("Payroll Period", PayrollPeriod);
                if PayrollPeriodTransactions.FindFirst() then begin
                    Message('Test 2');
                    case PayrollPeriodTransactions."Transaction Code" of
                        'GPAY':
                            begin
                                TotalGrossPayKsh := PayrollPeriodTransactions.Amount;
                            end;
                        'SHIF084':
                            SHIFundI := PayrollPeriodTransactions.Amount;
                        'SS144':
                            HousingLevyN := PayrollPeriodTransactions.Amount;
                        'TXBP':
                            TaxablePayO := PayrollPeriodTransactions.Amount;
                    end;
                end;
            end;
        }
    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group("Payroll Period")
                {
                    field(PayrollPeriod; PayrollPeriod)
                    {
                        TableRelation = "Payroll Periods"."Start Date";
                    }
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {

                }
            }
        }
    }

    // rendering
    // {
    //     layout(LayoutName)
    //     {
    //         Type = Excel;
    //         LayoutFile = 'mySpreadsheet.xlsx';
    //     }
    // }

    var
        ExemptionCertificateNo: Code[20];
        TotalCashPayA: Decimal;
        ValueofCarBenefitB: Decimal;
        ValueofMealsC: Decimal;
        NonCashBenefitsD: Decimal;
        TypeofHousing: Code[50];
        HousingBenefitF: Decimal;
        OtherBenefitsG: Decimal;
        TotalGrossPayKsh: Decimal;
        SHIFundI: Decimal;
        NSSFContJ: Decimal;
        OtherPensionContK: Decimal;
        PostRMFL: Decimal;
        MortageInterest: Decimal;
        HousingLevyN: Decimal;
        TaxablePayO: Decimal;
        MonthlyPersonalReliefP: Decimal;
        InsuranceReliefQ: Decimal;
        PAYETax: Decimal;
        SelfAssessedPAYETax: Decimal;
        ResidencyStatus: Code[20];
        PWD: Code[20];
        EmployeeRec: Record Employee;
        PayrollPeriodTransactions: Record "Payroll Period Transaction";
        PayrollPeriod: Date;
        EmployeeName: Text;
}