codeunit 52203504 "Generate P10"
{
    trigger OnRun()
    begin

    end;
    var
    PayrollPeriod: Date;
        CreateExcellFile: Codeunit "Create P10 Excell File";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollEmployerTransaction: Record "Payroll Employer Transaction";
        ExcelBuf: Record "Excel Buffer" temporary;
         CompanyInformation: Record "Company Information";
         RowNo: Integer;
        ColNo: Integer;
        LineNo: Integer;
        MaxRowNo: Integer;
        P10AllowanceType: Enum "P10 Transaction Type";

        Procedure CreateP10(PayPeriod: Date)
        var
        ExcelFileName: Text[250];
            PeriodName: Text[250];
        begin
        PeriodName := Format(PayPeriod, 0, '<Month Text>') + ' ' + Format(Date2DMY(PayPeriod, 3));
        ExcelFileName := StrSubstNo('P10 Report %1', PeriodName);
        CreateBasicInfoSheet(PayPeriod);
        CreateEmployeeDetailsSheet(PayPeriod);
        CreateDisabledEmployeeSheet(PayPeriod);
        ComputationofCarBenefit(PayPeriod);
        CreateInsuranceReliefSheet(PayPeriod);
        LumpsumPaymentSheet(PayPeriod);
        ArrearsDetails(PayPeriod);
        GenerateArrearsDetailsDisabled(PayPeriod);
        GenerateGratuityDetails(PayPeriod);
        GenerateFringeBenefitDetails(PayPeriod);
        GeneratePAYEPaymentCredits(PayPeriod);
        GenerateAffordableHousingLevyDetails(PayPeriod);
        GenerateTaxDueCalculation(PayPeriod);
        CreateExcelBook(ExcelFileName);

    end;

        local Procedure CreateBasicInfoSheet(PayPeriod: Date)
        var
        EndMonth: Date;
        begin
        EndMonth := CalcDate('CM',PayPeriod);
        RowNo := 0;
        ColNo := 0;
        MaxRowNo := 0;
        LineNo := 0;
        CompanyInformation.Get();
        ExcelBuf.DeleteAll();
        ExcelBuf.AddColumn('Kenya Revenue Authority', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PAYE Monthly Return', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
     
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Section A: Return Information', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Employers Personal Identification Number*', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(CompanyInformation."VAT Registration No.", false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Type of Return*', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Original', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Entity Type*', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Head Office', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Return Period From', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Format(PayPeriod), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Return Period To*', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Format(EndMonth), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        CreateExcelSheet('A_Basic_Info', true);
        end;

        local Procedure CreateEmployeeDetailsSheet(PayPeriod: Date)
        var
        EndMonth: Date;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        Emp: Record Employee;
        PayrollSalary: Record "Payroll Salary Card";
        CellType: Option Number,Text,Date,Time;
            CarBenefit: Decimal;
            OtherNonCashBenefit: Decimal;
            TotalNonCashBenefits: Decimal;
            K: Decimal;
            M: Decimal;
    begin
         EndMonth := CalcDate('CM',PayPeriod);
         ExcelBuf.NewRow();
         ExcelBuf.NewRow();
         ExcelBuf.NewRow();
         ExcelBuf.AddColumn('PIN of Employee',false,'',true,false,false,'', CellType::Text);
         ExcelBuf.AddColumn('Name of Employee',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Resident Status',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Type of Employee',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Basic Salary',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Housing Allowance',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Transport Allowance',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Leave Pay',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Over Time Allowance',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn(StrSubstNo('Director''s Fee'),false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Lump Sum Payment if Any',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Other Allowance',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Total Cash Pay (A)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Value of Car Benefit ("Value of Car Benefit" from D_Computation_Of_Car_Benefit)(B)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Other Non Cash Benefits (C)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Total Non Cash Benefits (D)=(C + E)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Value of Meals (E)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Type of Housing',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Rent of House/Market Value',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Computed Rent of House (F)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Rent Recovered From Employee (G)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Net Value of Housing (Ksh) (H)= (F-G)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Total Gross Pay (Ksh) (I) =(A + D + E + H + B)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Social Health Insurance Fund (J)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Actual Pension Contribution (K)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Post Retirement Medical Fund (L)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Mortgage Interest (M)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Affordable Housing Levy (N)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Amount of Benefit (O) = (K + M)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Taxable Pay (Kshs) (P) = (I - J  - L  - N - O)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Tax Payable (Kshs) (Q) = (P)* Slab Rate',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Monthly Personal Relief (Ksh) (R)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('Amount of Insurance Relief (Total of "Amount of Insurance Relief" from E_Computation_Of_Insurance_Relief) (S)',false,'',true,false,false,'', CellType::Text);
            ExcelBuf.AddColumn('PAYE Tax(Ksh)(T) = (Q - R - S-N)',false,'',true,false,false,'', CellType::Text);
        ExcelBuf.AddColumn('Self Assessed PAYE Tax (Ksh)', false, '', true, false, false, '', CellType::Text);
            Emp.Reset();
            Emp.SetRange("Pay Period Filter",PayPeriod);
            if Emp.FindSet() then begin
                repeat
                    Emp.CalcFields("Net Pay", "Basic Pay", "Gross Pay", "Taxable Pay");
                    if Emp."Net Pay" <> 0 then begin
                        K := 0;
                        M := 0;
                        ExcelBuf.NewRow();
                        ExcelBuf.AddColumn(Emp."KRA Number", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                        ExcelBuf.AddColumn(Emp.FullName(), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                        ExcelBuf.AddColumn('Resident', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                        ExcelBuf.AddColumn(Format(Emp."Type of Employee"), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                        ExcelBuf.AddColumn(Format(Emp."Basic Pay"), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::House)), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::Transport)), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::Leave)), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Over Time")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Directors Fee")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Lump Sum Payment")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Other Allowance")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        CarBenefit := 0;
                        OtherNonCashBenefit := 0;
                        CarBenefit := GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Car Benefit");
                        OtherNonCashBenefit := GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Non-Cash Benefit");
                        TotalNonCashBenefits := CarBenefit + OtherNonCashBenefit;
                        ExcelBuf.AddColumn(Format(Emp."Gross Pay" - TotalNonCashBenefits), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(CarBenefit), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(OtherNonCashBenefit), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(CarBenefit + OtherNonCashBenefit), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(0), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(0), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                        ExcelBuf.AddColumn(Format(0), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(0), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(0), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(0), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(Emp."Gross Pay"), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Health Insurance")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        K := GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Pension Contribution");
                        ExcelBuf.AddColumn(K, false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Post Retirement Medical Scheme")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        M := GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Mortgage Interest");
                        ExcelBuf.AddColumn(M, false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Housing Levy")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(K + M, false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(Emp."Taxable Pay"), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Tax Charged")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Personal Relief")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Insurance Relief")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::PAYE)), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::PAYE)), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    end;
            until Emp.Next() = 0;
        end;
        CreateExcelSheet('B_Employee_Details', false);
    End;

    local Procedure CreateDisabledEmployeeSheet(PayPeriod: Date)
    var
        EndMonth: Date;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        Emp: Record Employee;
        CellType: Option Number,Text,Date,Time;
        CarBenefit: Decimal;
        OtherNonCashBenefit: Decimal;
        TotalNonCashBenefits: Decimal;
        K: Decimal;
        M: Decimal;
    begin
        EndMonth := CalcDate('CM', PayPeriod);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('PIN of Employee', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Name of Employee', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Resident Status', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Type of Employee', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Exemption Certificate Number', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Basic Salary', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Housing Allowance', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Transport Allowance', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Leave Pay', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Over Time Allowance', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn(StrSubstNo('Director''s Fee'), false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Lump Sum Payment if Any', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Other Allowance', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Total Cash Pay (A)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Value of Car Benefit ("Value of Car Benefit" from D_Computation_Of_Car_Benefit)(B)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Other Non Cash Benefits (C)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Total Non Cash Benefits (D)=(C + E)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Value of Meals (E)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Global Income (In case of non full time service director) (E)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Rent of House/Market Value', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Computed Rent of House (F)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Rent Recovered From Employee (G)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Net Value of Housing (Ksh) (H)= (F-G)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Total Gross Pay (Ksh) (I) =(A + D + E + H + B)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Social Health Insurance Fund (J)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Actual Pension Contribution (K)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Post Retirement Medical Fund (L)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Mortgage Interest (M)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Affordable Housing Levy (N)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Amount of Benefit (O) =(Lower of J,K,L+M)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Taxable Pay (Kshs) (P) = (I - J  - L  - N - O)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Tax Payable (Kshs) (R) = (Q)* Slab Rate', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Monthly Personal Relief (Ksh) (R)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Amount of Insurance Relief (Total of "Amount of Insurance Relief" from E_Computation_Of_Insurance_Relief) (S)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('PAYE Tax(Ksh)(U) = (R-S-T-N)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Self Assessed PAYE Tax (Ksh)', false, '', true, false, false, '', CellType::Text);
        Emp.Reset();
        Emp.SetRange(Disabled, true);
        //Emp.SetFilter("Exemption Certificate Number", '<>%1', '');
        Emp.SetRange("Pay Period Filter", PayPeriod);
        if Emp.FindSet() then begin
            repeat
                Emp.CalcFields("Net Pay", "Basic Pay", "Gross Pay", "Taxable Pay");
                if Emp."Net Pay" <> 0 then begin
                    K := 0;
                    M := 0;
                    ExcelBuf.NewRow();
                    ExcelBuf.AddColumn(Emp."KRA Number", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Emp.FullName(), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn('Resident', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(Emp."Type of Employee"), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Emp."Exemption Certificate Number", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(Emp."Basic Pay"), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::House)), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::Transport)), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::Leave)), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Over Time")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Directors Fee")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Lump Sum Payment")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Other Allowance")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    CarBenefit := 0;
                    OtherNonCashBenefit := 0;
                    CarBenefit := GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Car Benefit");
                    OtherNonCashBenefit := GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Non-Cash Benefit");
                    TotalNonCashBenefits := CarBenefit + OtherNonCashBenefit;
                    ExcelBuf.AddColumn(Format(Emp."Gross Pay" - TotalNonCashBenefits), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(CarBenefit), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(OtherNonCashBenefit), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(CarBenefit + OtherNonCashBenefit), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(0), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(0), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(0), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(0), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(0), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(0), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(Emp."Gross Pay"), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Health Insurance")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Pension Contribution")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Post Retirement Medical Scheme")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Mortgage Interest")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Housing Levy")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(0), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(Emp."Gross Pay"), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Tax Charged")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Personal Relief")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Insurance Relief")), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::PAYE)), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::PAYE)), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                end;
            until Emp.Next() = 0;
        end;
        CreateExcelSheet('C_Disabled_Employee_Details', false);
    end;


    Local Procedure ComputationofCarBenefit(Payperiod: Date)
    var
        EndMonth: Date;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        Emp: Record Employee;
    begin
        EndMonth := CalcDate('CM', PayPeriod);
        ExcelBuf.NewRow();
        ExcelBuf.NewRow();
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('PIN of Employee', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Reference to Section', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Car Registration Number', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Make', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Body Type', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('CC Rating', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Type of Car Cost', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Cost of Hiring/Leasing (Ksh)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Cost of Owned Car(Ksh)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Date);
        ExcelBuf.AddColumn('Value of Car Benefit (Ksh)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);

        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
        PayrollPeriodTransaction.SetRange("P10 Allowance Type", P10AllowanceType::"Car Benefit");
        if PayrollPeriodTransaction.FindSet() then begin
            repeat
                Emp.Get(PayrollPeriodTransaction."Employee Code");
                ExcelBuf.NewRow();
                ExcelBuf.AddColumn(Emp."KRA Number", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn(Format(PayrollPeriodTransaction.Amount), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
            until PayrollPeriodTransaction.Next() = 0;
        end;
        CreateExcelSheet('D_Computation_Of_Car_Benefit', false);
    end;

    Local Procedure CreateInsuranceReliefSheet(PayPeriod: Date)
    var
        EndMonth: Date;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        Emp: Record Employee;
    begin
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('PIN of Employee', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Reference to Section', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PIN of Insurance Company', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Name of Insurance Company', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Purpose of Policy', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Insurance Policy Number', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Policy Holder', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Age of Child', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Commencement Date', false, '', true, false, false, '', ExcelBuf."Cell Type"::Date);
        ExcelBuf.AddColumn('Maturity Date', false, '', true, false, false, '', ExcelBuf."Cell Type"::Date);
        ExcelBuf.AddColumn('Sum Assured (Ksh)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn('Premium Paid Till Month (Ksh)(A)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn('Date of Payment of Premium', false, '', true, false, false, '', ExcelBuf."Cell Type"::Date);
        ExcelBuf.AddColumn('Amount of Insurance Relief (Ksh)(A)*15%', false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
        PayrollPeriodTransaction.SetRange("Transaction Code", 'INSR');
        if PayrollPeriodTransaction.FindSet() then begin
            repeat
                Emp.Get(PayrollPeriodTransaction."Employee Code");
                ExcelBuf.NewRow();
                ExcelBuf.AddColumn(Emp."KRA Number", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Date);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Date);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Date);
                ExcelBuf.AddColumn(PayrollPeriodTransaction.Amount, false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
            until PayrollPeriodTransaction.Next() = 0;
        end;
        CreateExcelSheet('E_Computation_Of_Insurance_Relief', false);
    end;

    local Procedure LumpsumPaymentSheet(PayPeriod: Date)
    var
        EndMonth: Date;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollPeriodTransactionb: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        Emp: Record Employee;
        A: Decimal;
        B: Decimal;
        GratuityPaye: Decimal;
    begin
        EndMonth := CalcDate('CM', PayPeriod);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('PIN of Employee', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Name of Employee', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Employment Start Date', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Employment End Date', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Lump Sum Payment Due Year', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Lump Sum Payment Paid Year', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Amount of Gross Lump Sum Payment (Ksh) (A)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Emolument of lumpsum Payment Due Year (Ksh)/Emolument of lumpsum Payment Due Month (Ksh) (B)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total Revised Income (Ksh) (C) = (A + B)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PAYE Deducted on Revised Income (Ksh) D', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PAYE Paid in Lump Sum Payment Due Year (Ksh)/Lumpsum Payment Due Month (Ksh) (E)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Amount of PAYE tax Payable (Ksh) (F) = (D - E)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        /*PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
        PayrollPeriodTransaction.SetRange("P10 Allowance Type", P10AllowanceType::"Lump Sum Payment");
        if PayrollPeriodTransaction.FindSet() then begin
            repeat
            A := 0;
            B := 0;
            GratuityPaye := 0;
            PayrollTransactionCode.Reset();
            PayrollTransactionCode.SetRange("Special Transactions",PayrollTransactionCode."Special Transactions"::"PAYE on Gratuity");
            if PayrollTransactionCode.FindSet() then begin
                repeat
                PayrollPeriodTransactionb.Reset();
                PayrollPeriodTransactionb.SetRange("Payroll Period", PayPeriod);
                PayrollPeriodTransactionb.SetRange("Employee Code", PayrollPeriodTransaction."Employee Code");
                PayrollPeriodTransactionb.SetRange("Transaction Code", PayrollTransactionCode."Transaction Code");
                if PayrollPeriodTransactionb.FindSet() then begin
                    repeat
                        GratuityPaye += PayrollPeriodTransactionb.Amount;
                    until PayrollPeriodTransactionb.Next() = 0;
                end;
                until PayrollTransactionCode.Next() = 0;
            end;
                Emp.Get(PayrollPeriodTransaction."Employee Code");
                ExcelBuf.NewRow();
                ExcelBuf.AddColumn(Emp."KRA Number", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Emp.FullName(), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Format(Emp."Employment Date"), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Format(Emp."Contract End Date"), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Format(Date2DMY(Today, 3)), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Format(Date2DMY(Today, 3)), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                A := PayrollPeriodTransaction.Amount;
                ExcelBuf.AddColumn(A, false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                B := 0;
                ExcelBuf.AddColumn(B, false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(A+B, false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(GratuityPaye, false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(GratuityPaye, false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
            until PayrollPeriodTransaction.Next() = 0;
        end;*/
        CreateExcelSheet('F_Lump_Sum_Payment', false);
    end;

    local Procedure ArrearsDetails(PayPeriod: Date)
    var
        EndMonth: Date;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        Emp: Record Employee;
        begin
        EndMonth := CalcDate('CM', PayPeriod);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('PIN of Employee', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Name of Employee', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Arrears for the Month', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Arrears Year', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Resident Status', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Type of Employee', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Basic Salary', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Housing Allowance', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Transport Allowance', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Leave Pay', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Over Time Allowance', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(StrSubstNo('Director''s Fee'), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Lump Sum Payment if Any', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Other Allowance', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total Cash Pay (A)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Value of Car Benefit ("Value of Car Benefit" from D_Computation_Of_Car_Benefit)(B)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Other Non Cash Benefits (C)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total Non Cash Benefits (D)=(C + E)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Value of Meals (E)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Type of Housing', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Rent of House/Market Value', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Computed Rent of House (F)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Rent Recovered From Employee (G)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Value of Housing (Ksh) (H)= (F-G)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total Gross Pay (Ksh) (I) =(A + D + E + H + B)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Social Health Insurance Fund (J)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Actual Pension Contribution (K)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Post Retirement Medical Fund (L)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Mortgage Interest (M)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Deposit on Home Ownership Svaing Plan (Max 96000 ksh or 8000 ksh a month) (N)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Amount of Benefit (O) =(Lower of J,K,L+M or N)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Taxable Pay (Kshs) (P) = (I - J  - L  - N - O)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Tax Payable (Kshs) (Q) = (P)* Slab Rate', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Monthly Personal Relief (Ksh) (R)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Amount of Insurance Relief (Total of "Amount of Insurance Relief" from E_Computation_Of_Insurance_Relief) (S)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PAYE Tax(Ksh)(T) = (Q-R-S)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Amount of PAYE already Paid (Ksh) (U)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Final PAYE Tax (Ksh) (V) = (T-U)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Self Assessed PAYE Tax (Ksh)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        Emp.Reset();
        Emp.SetRange("Pay Period Filter", PayPeriod);
        Emp.SetRange(Disabled, false);
        if Emp.FindSet() then begin
            repeat
              if Emp."Net Pay" <> 0 then begin
                    Emp.CalcFields("Gross Pay", "Net Pay", "Basic Pay", "Taxable Pay");
                    ExcelBuf.NewRow();
                    ExcelBuf.AddColumn(Emp."KRA Number", false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Emp.FullName(), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(Date2DMY(Payperiod,3)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn('Resident', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(Emp."Type of Employee"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(Emp."Basic Pay"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::House)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::Transport)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::Leave)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Over Time")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Directors Fee")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Lump Sum Payment")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Other Allowance")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(Emp."Gross Pay"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Car Benefit")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Non-Cash Benefit")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Car Benefit") + GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Non-Cash Benefit")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Meals")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Emp."Gross Pay", false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Health Insurance")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Pension Contribution")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Post Retirement Medical Scheme")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Mortgage Interest")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Housing Levy")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(0), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Emp."Gross Pay", false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Tax Charged")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Personal Relief")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Insurance Relief")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::PAYE)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::PAYE)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                end;
            until Emp.Next() = 0;
        end;
        CreateExcelSheet('G_Arrears_Details', false);
    end;

    local Procedure GenerateArrearsDetailsDisabled(PayPeriod: Date)
    var
        EndMonth: Date;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        Emp: Record Employee;
    begin
        EndMonth := CalcDate('CM', PayPeriod);
        ExcelBuf.NewRow();
        ExcelBuf.NewRow();
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('PIN of Employee', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Name of Employee', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Arrears for the Month', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Arrears Year', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Resident Status', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Type of Employee', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Exemption Certificate Number', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Basic Salary', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Housing Allowance', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Transport Allowance', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Leave Pay', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Over Time Allowance', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(StrSubstNo('Director''s Fee'), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Lump Sum Payment if Any', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Other Allowance', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total Cash Pay (A)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Value of Car Benefit ("Value of Car Benefit" from D_Computation_Of_Car_Benefit)(B)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Other Non Cash Benefits (C)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total Non Cash Benefits (D)=(C + E)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Value of Meals (E)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Type of Housing', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Rent of House/Market Value', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Computed Rent of House (F)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Rent Recovered From Employee (G)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Net Value of Housing (Ksh) (H)= (F-G)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total Gross Pay (Ksh) (I) =(A + D + E + H + B)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Social Health Insurance Fund (J)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Actual Pension Contribution (K)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Post Retirement Medical Fund (L)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Mortgage Interest (M)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Affordable Housing Levy (N)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Amount of Benefit (O) =(K+M )', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Exemption for Persons with Disability (Ksh) (P)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Taxable Pay (Kshs) (Q) = (I - J  - L  - N - O -P)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Tax Payable (Kshs) (R) = (Q)* Slab Rate', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Monthly Personal Relief (Ksh) (S)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Amount of Insurance Relief (Total of "Amount of Insurance Relief" from E_Computation_Of_Insurance_Relief) (T)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PAYE Tax(Ksh)(U) = (R-S-T-N)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Amount of PAYE already Paid (Ksh) (V)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Final PAYE Tax (Ksh) (W) = (U-V)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Self Assessed PAYE Tax (Ksh)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        Emp.Reset();
        Emp.SetRange("Pay Period Filter", PayPeriod);
        Emp.SetRange(Disabled, true);
        if Emp.FindSet() then begin
            repeat
                if Emp."Net Pay" <> 0 then begin
                    Emp.CalcFields("Gross Pay", "Net Pay", "Basic Pay", "Taxable Pay");
                    ExcelBuf.NewRow();
                    ExcelBuf.AddColumn(Emp."KRA Number", false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Emp.FullName(), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(Date2DMY(Payperiod, 3)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn('Resident', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(Emp."Type of Employee"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(Emp."Basic Pay"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::House)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::Transport)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::Leave)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Over Time")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Directors Fee")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Lump Sum Payment")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Other Allowance")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(Emp."Gross Pay"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Car Benefit")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Non-Cash Benefit")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Car Benefit") + GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Non-Cash Benefit")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Meals")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Emp."Gross Pay", false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Health Insurance")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Pension Contribution")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Post Retirement Medical Scheme")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Mortgage Interest")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Housing Levy")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(0), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Emp."Gross Pay", false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Tax Charged")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Personal Relief")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::"Insurance Relief")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::PAYE)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::PAYE)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
              end;
            until Emp.Next() = 0;
        end;
        CreateExcelSheet('G_Arrears_Dtls_DE', false);
    end;

    local Procedure GenerateGratuityDetails(PayPeriod: Date)
    var
        EndMonth: Date;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollPeriodTransactionb: Record "Payroll Period Transaction";
        Emp: Record Employee;
        PayrollTransactionCode: Record "Payroll Transaction Code";
        PayrollTransactionCodeb: Record "Payroll Transaction Code";
        GratuityCode: Code[20];
        GratuityPayeCode: Code[20];
    begin
        EndMonth := CalcDate('CM', PayPeriod);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('PIN of Employee', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Name of Employee', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Gratuity Paid Month', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Gratuity Paid Year', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Gratuity Related/Paid Year', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Gratuity Period (Years)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Gratuity Value (Ksh)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Amount of Tax Payable on Gratuity (Ksh)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        PayrollTransactionCode.Reset();
        PayrollTransactionCode.SetRange("Special Transactions", PayrollTransactionCode."Special Transactions"::Gratuity);
        if PayrollTransactionCode.FindFirst() then
            GratuityCode := PayrollTransactionCode."Transaction Code"
        else
            GratuityCode := '';
        PayrollTransactionCodeb.Reset();
        PayrollTransactionCodeb.SetRange("Special Transactions", PayrollTransactionCode."Special Transactions"::"PAYE on Gratuity");
        if PayrollTransactionCodeb.FindFirst() then
            GratuityPayeCode := PayrollTransactionCodeb."Transaction Code"
        else
            GratuityPayeCode := '';

        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
        PayrollPeriodTransaction.SetRange("Transaction Code", GratuityCode);
        if PayrollPeriodTransaction.FindSet() then begin
            repeat
                Emp.Get(PayrollPeriodTransaction."Employee Code");
                ExcelBuf.NewRow();
                ExcelBuf.AddColumn(Emp."KRA Number", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Emp.FullName(), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Format(PayPeriod, 0, '<Month Text>'), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Format(Date2DMY(PayPeriod, 3)), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Format(Date2DMY(PayPeriod, 3)), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Format('1.5'), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Format(PayrollPeriodTransaction.Amount), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                PayrollPeriodTransactionb.Reset();
                PayrollPeriodTransactionb.SetRange("Payroll Period", PayPeriod);
                PayrollPeriodTransactionb.SetRange("Transaction Code", GratuityPayeCode);
                PayrollPeriodTransactionb.SetRange("Employee Code", PayrollPeriodTransaction."Employee Code");
                if PayrollPeriodTransactionb.FindFirst() then
                    ExcelBuf.AddColumn(PayrollPeriodTransactionb.Amount, false, '', false, false, false, '', ExcelBuf."Cell Type"::Text)
                else
                    ExcelBuf.AddColumn(0, false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
            until PayrollPeriodTransaction.Next() = 0;
        end;
        CreateExcelSheet('I_Gratuity_Details', false);
    end;

    local Procedure GenerateFringeBenefitDetails(PayPeriod: Date)
    var
        EndMonth: Date;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        Emp: Record Employee;
        PayrollTransactionCode: Record "Payroll Transaction Code";
        PayrollVitalSetup: Record "Payroll Vital Setup";
        FringeBenefit: Decimal;
        Bal: Decimal;
        MarketRate: Decimal;
        InterestOnLoan: Decimal;
    begin
        EndMonth := CalcDate('CM', PayPeriod);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('PIN of Employee', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Name of Employee', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Loan Account Number', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Loan Amount (Ksh)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Amount of Loan Outstanding (Ksh) (A)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Rate of Interest on Loan (B)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Interest on Loan (C) = (A * B)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Prescribed Market Interest Rate (%) (D)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Prescribed Market Interest Rate (Ksh) (E) = (A * D)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Amount of Fringe Benefit (Ksh) (F) = (E - C)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Amount of Fringe Benefit Tax (Ksh) (G) = (F)*30%', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        PayrollVitalSetup.Get();
        MarketRate := PayrollVitalSetup."Loan Market Rate";
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
        PayrollPeriodTransaction.SetRange("P10 Allowance Type", PayrollPeriodTransaction."P10 Allowance Type"::House);
        if PayrollPeriodTransaction.FindSet() then begin
            repeat
                FringeBenefit := 0;
                Bal := 0;
                InterestOnLoan := 0;
                FringeBenefit := PayrollPeriodTransaction.Amount;
                Emp.Get(PayrollPeriodTransaction."Employee Code");
                ExcelBuf.NewRow();
                ExcelBuf.AddColumn(Emp."KRA Number", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Emp.FullName(), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Emp."Bank Account No.", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Format(0), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                Bal := FringeBenefit / 0.04;
                ExcelBuf.AddColumn(Bal, false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(4, false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                InterestOnLoan := Bal * 0.04;
                ExcelBuf.AddColumn(Format(InterestOnLoan), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(MarketRate, false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn((MarketRate / 100) * Bal, false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(FringeBenefit, false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(0.3 * FringeBenefit, false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
            until PayrollPeriodTransaction.Next() = 0;
        end;
        CreateExcelSheet('J_FBT_Dtls', false);
    end;

    local procedure GeneratePAYEPaymentCredits(PayPeriod: Date)
    var
        EndMonth: Date;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        Emp: Record Employee;
        PayrollTransactionCode: Record "Payroll Transaction Code";
        CompanyInfo: Record "Company Information";
        TotalPAYE: Decimal;
    begin
        EndMonth := CalcDate('CM', PayPeriod);
        ExcelBuf.NewRow();
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Section K1: Advance Payment', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Payment Registration Number', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Date of Deposit', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Amount of PAYE Tax Paid (Ksh)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);

        // Add rows for advance payment data
        ExcelBuf.NewRow();
        // PayrollPeriodTransaction.Reset();
        // PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
        // PayrollPeriodTransaction.SetRange("P10 Allowance Type", PayrollPeriodTransaction."P10 Allowance Type"::PAYE);
        // if PayrollPeriodTransaction.FindSet() then begin
        //     repeat
        //         ExcelBuf.NewRow();
        //         ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        //         ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        //         ExcelBuf.AddColumn(Format(PayrollPeriodTransaction.Amount), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
        //     until PayrollPeriodTransaction.Next() = 0;
        // end;

        // Add total row for Section K1
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Total', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('0.00', false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);

        // Section K2: Self Assessment Tax
        ExcelBuf.NewRow();
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Section K2: Self Assessment Tax', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Payment Registration Number', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Date of Deposit', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Amount of PAYE Tax Paid (Ksh)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        CompanyInfo.Get();
        // Add rows for self assessment data
        ExcelBuf.NewRow();
        TotalPAYE := 0;
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
        PayrollPeriodTransaction.SetRange("P10 Allowance Type", PayrollPeriodTransaction."P10 Allowance Type"::PAYE);
        if PayrollPeriodTransaction.FindSet() then begin
            PayrollPeriodTransaction.CalcSums(Amount);
            TotalPAYE := PayrollPeriodTransaction.Amount;
        end;
        ExcelBuf.AddColumn(CompanyInfo."VAT Registration No.", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Date);
        ExcelBuf.AddColumn(Format(TotalPAYE), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        // Add total row for Section K2
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Total', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Format(TotalPAYE), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);


        CreateExcelSheet('K_PAYE_Payment_Credits', false);
    end;

    local procedure GenerateAffordableHousingLevyDetails(PayPeriod: Date)
    var
        EndMonth: Date;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        Emp: Record Employee;
        PayrollTransactionCode: Record "Payroll Transaction Code";
        TotalEmployeeContribution: Decimal;
        TotalEmployerContribution: Decimal;
        TotalContribution: Decimal;
        EmployeeContribution: Decimal;
        EmployerContribution: Decimal;
    begin
        EndMonth := CalcDate('CM', PayPeriod);
        ExcelBuf.NewRow();
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Section M : Details of Affordable Housing Levy', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Member Number (ID Number)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Member Name', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('KRA PIN', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Gross Salary', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Basic Salary', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Member Contribution - Housing Levy (A)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Employer Contribution (B)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total Contribution (A+B) (Ksh)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);

        // Initialize totals
        TotalEmployeeContribution := 0;
        TotalEmployerContribution := 0;

        // Add employee data for housing levy
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
        PayrollPeriodTransaction.SetRange("P10 Allowance Type", PayrollPeriodTransaction."P10 Allowance Type"::"Housing Levy");
        if PayrollPeriodTransaction.FindSet() then begin
            repeat
                Emp.Reset();
                Emp.SetRange("Pay Period Filter", PayPeriod);
                Emp.SetRange("No.", PayrollPeriodTransaction."Employee Code");
                if Emp.FindFirst() then
                    Emp.CalcFields("Gross Pay", "Basic Pay");
                EmployeeContribution := PayrollPeriodTransaction.Amount;
                EmployerContribution := EmployeeContribution;
                TotalContribution := EmployeeContribution + EmployerContribution;
                ExcelBuf.NewRow();
                ExcelBuf.AddColumn(Emp."National ID", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Emp.FullName(), false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Emp."KRA Number", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Format(Emp."Gross Pay"), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn(Format(Emp."Basic Pay"), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn(Format(EmployeeContribution), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn(Format(EmployerContribution), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn(Format(TotalContribution), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

                // Add to totals
                TotalEmployeeContribution += EmployeeContribution;
                TotalEmployerContribution += EmployerContribution;
            until PayrollPeriodTransaction.Next() = 0;
        end;

        // Add sum total row
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Sum of Total Contribution', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Format(TotalEmployeeContribution), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(Format(TotalEmployerContribution), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn(Format(TotalEmployeeContribution + TotalEmployerContribution), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        CreateExcelSheet('M_Affordable_Housing_Levy_Dtls', false);
    end;

    local procedure GenerateTaxDueCalculation(PayPeriod: Date)
    var
        EndMonth: Date;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        Emp: Record Employee;
        TotalEmployees: Decimal;
        PAYETaxDeducted: Decimal;
        PAYETaxDisabled: Decimal;
        PAYETaxLumpSum: Decimal;
        PAYETaxArrears: Decimal;
        PAYETaxArrearsDisabled: Decimal;
        PAYETaxGratuity: Decimal;
        TotalTaxDue: Decimal;
        TotalNITADtls: Decimal;
        TotalFringeBenefits: Decimal;
        TotalHousingLevy: Decimal;
        TotalPayable: Decimal;
        ContributingMembersHousingLevy: Integer;
    begin
        EndMonth := CalcDate('CM', PayPeriod);
        ExcelBuf.NewRow();
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Section L : Calculation of Tax Due', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Sr. No.', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Description', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Amount (Ksh)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);

        // Calculate totals from different sections
        // 1. Total Employees
        Emp.Reset();
        Emp.SetRange("Pay Period Filter", PayPeriod);
        if Emp.FindSet() then begin
            repeat
                Emp.CalcFields("Net Pay", "Gross Pay", "Basic Pay", "Taxable Pay");
                if Emp."Net Pay" <> 0 then
                    TotalEmployees += 1;
            until Emp.Next() = 0;
        end;
        TotalNITADtls := TotalEmployees * 50; // NITA amount is 50 per employee

        // 2. PAYE Tax deducted from Employee(s) (Total of "Self Assessed PAYE Tax" from B_Employees_Dtls)
        PAYETaxDeducted := GetTotalPAYEFromSection(PayPeriod, false);

        // 3. PAYE Tax deducted from Persons with Disability (Total of "Self Assessed PAYE Tax" from C_Disabled_Employees_Dtls)
        PAYETaxDisabled := GetTotalPAYEFromSection(PayPeriod, true);

        // 4. PAYE Tax on Lump Sum Payment on Termination (Total from F_Lump_Sum_Payments_Dtls)
        PAYETaxLumpSum := GetTotalLumpSumPAYE(PayPeriod);

        // 5. PAYE Tax deducted from Employee(s) on Arrears (Total from G_Arrears_Dtls_E)
        PAYETaxArrears := GetTotalArrearsPAYE(PayPeriod, false);

        // 6. PAYE Tax deducted from Persons with Disability on Arrears (Total from H_Arrears_Dtls_DE)
        PAYETaxArrearsDisabled := GetTotalArrearsPAYE(PayPeriod, true);

        // 7. PAYE Tax deducted on Gratuity (Total from I_Gratuity_Dtls)
        PAYETaxGratuity := GetTotalGratuityPAYE(PayPeriod);

        // 8. Fringe Benefit Tax (Total from J_FBT_Dtls)
        TotalFringeBenefits := GetTotalFringeBenefitTax(PayPeriod);

        // 9. Affordable Housing Levy (Total from M_Affordable_Housing_Levy_Dtls)
        TotalHousingLevy := GetTotalHousingLevy(PayPeriod, ContributingMembersHousingLevy);

        // Add rows with calculations
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('1', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total Employees (Total records of B_Employees_Dtls and C_Disabled_Employees_Dtls)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Format(TotalEmployees), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('2', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PAYE Tax deducted from the Employee(s) (Total of "Self Assessed PAYE Tax" from B_Employees_Dtls)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Format(PAYETaxDeducted), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('3', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PAYE Tax deducted from Persons with Disability (Total of "Self Assessed PAYE Tax" from C_Disabled_Employees_Dtls)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Format(PAYETaxDisabled), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('4', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PAYE Tax on Lump Sum Payment on Termination (Total of "Amount of PAYE Payable" from F_Lump_Sum_Payments_Dtls)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Format(PAYETaxLumpSum), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('5', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PAYE Tax deducted from Employee(s) on Arrears (Total of "Self Assessed PAYE Tax" from G_Arrears_Dtls_E)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Format(PAYETaxArrears), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('6', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PAYE Tax deducted from Persons with Disability on Arrears (Total of "Self Assessed PAYE Tax" from H_Arrears_Dtls_DE)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Format(PAYETaxArrearsDisabled), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('7', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PAYE Tax deducted on Gratuity (Total of "Amount of Tax Payable on Gratuity" from I_Gratuity_Dtls)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Format(PAYETaxGratuity), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        // 8. Fringe Benefit Tax
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('8', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Fringe Benefit Tax (Total of "Amount of Fringe Benefit Tax" from J_FBT_Dtls)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(TotalFringeBenefits, false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        // 9. Total PAYE Tax Payable for the Month (2+3+4+5+6+7+8)
        TotalTaxDue := PAYETaxDeducted + PAYETaxDisabled + PAYETaxLumpSum + PAYETaxArrears + PAYETaxArrearsDisabled + PAYETaxGratuity + TotalFringeBenefits;
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('9', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total PAYE Tax Payable for the Month (2+3+4+5+6+7+8)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Format(TotalTaxDue), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        // 10. Previous month PAYE Tax (If the amount was less than 100 Ksh and not paid)
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('10', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Previous month PAYE Tax (If the amount was less than 100 Ksh and not paid) *', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('0.00', false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        // 11. Paye Tax deducted from the Employee(s) Without PIN
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('11', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Paye Tax deducted from the Employee(s) Without PIN', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('0.00', false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        // 12. Total PAYE Tax Payable (9+10+11)
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('12', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total PAYE Tax Payable (9+10+11)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Format(TotalTaxDue), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);

        // 13. PAYE Paid in Advance (Total of "Amount of PAYE Tax Paid" from K_PAYE_Payment_Credits)
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('13', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('PAYE Paid in Advance (Total of "Amount of PAYE Tax Paid" from K_PAYE_Payment_Credits)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('0.00', false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        // 14. Net PAYE Tax Payable (12-13)
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('14', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Net PAYE Tax Payable (12-13)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Format(TotalTaxDue), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        // 15. Total Housing Levy Contributing Members (Total records of M_Housing_Levy_Dtls)
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('15', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total Housing Levy Contributing Members (Total records of M_Housing_Levy_Dtls)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(ContributingMembersHousingLevy, false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        // 16. Total Housing Levy Contribution (Total of "Total Contribution" from M_Housing_Levy_Dtls)
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('16', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total Housing Levy Contribution (Total of "Total Contribution" from M_Housing_Levy_Dtls)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(TotalHousingLevy, false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        // 17. Total NITA Levy Contributing Members (Total records of M1_NITA_Levy_Dtls)
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('17', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total NITA Levy Contributing Members (Total records of M1_NITA_Levy_Dtls)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(TotalEmployees, false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        // 18. Total NITA Levy Contribution (Total of "Standard NITA Deduction" from M1_NITA_Levy_Dtls)
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('18', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total NITA Levy Contribution (Total of "Standard NITA Deduction" from M1_NITA_Levy_Dtls)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(TotalNITADtls, false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        // 19. Total Payable (14+16+18)
        TotalPayable := TotalTaxDue + TotalHousingLevy + TotalNITADtls;
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('19', false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Total Payable (14+16+18)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(Format(TotalPayable), false, '', false, false, false, '', ExcelBuf."Cell Type"::Number);

        CreateExcelSheet('N_Tax_Due', false);
    end;

    local procedure GetTotalPAYEFromSection(PayPeriod: Date; IsDisabled: Boolean): Decimal
    var
        Emp: Record Employee;
        TotalPAYE: Decimal;
    begin
        TotalPAYE := 0;
        Emp.Reset();
        Emp.SetRange("Pay Period Filter", PayPeriod);
        Emp.SetRange(Disabled, IsDisabled);
        if Emp.FindSet() then begin
            repeat
                Emp.CalcFields("Net Pay", "Taxable Pay", "Gross Pay", "Basic Pay");
                if Emp."Net Pay" <> 0 then begin
                    TotalPAYE += GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::PAYE);
                end;
            until Emp.Next() = 0;
        end;
        exit(TotalPAYE);
    end;

    local procedure GetTotalLumpSumPAYE(PayPeriod: Date): Decimal
    var
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        TotalPAYE: Decimal;
        GratuityCode: Code[20];
        GratuityPayeCode: Code[20];
        PayrollPeriodTransactionb: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
    begin
        PayrollTransactionCode.Reset();
        PayrollTransactionCode.SetRange("Special Transactions", PayrollTransactionCode."Special Transactions"::"PAYE on Gratuity");
        if PayrollTransactionCode.FindFirst() then
            GratuityPayeCode := PayrollTransactionCode."Transaction Code"
        else
            GratuityPayeCode := '';
        if GratuityPayeCode = '' then
            exit(0);
        TotalPAYE := 0;
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
        PayrollPeriodTransaction.SetRange("Transaction Code", GratuityPayeCode);
        if PayrollPeriodTransaction.FindSet() then begin
            repeat
                TotalPAYE += PayrollPeriodTransaction.Amount;
            until PayrollPeriodTransaction.Next() = 0;
        end;
        exit(TotalPAYE);
    end;

    local procedure GetTotalArrearsPAYE(PayPeriod: Date; IsDisabled: Boolean): Decimal
    var
        Emp: Record Employee;
        TotalPAYE: Decimal;
    begin
        TotalPAYE := 0;
        Emp.Reset();
        Emp.SetRange("Pay Period Filter", PayPeriod);
        Emp.SetRange(Disabled, IsDisabled);
        if Emp.FindSet() then begin
            repeat
                if Emp."Net Pay" <> 0 then begin
                    Emp.CalcFields("Net Pay", "Taxable Pay", "Gross Pay", "Basic Pay");
                    TotalPAYE += GetP10Allowance(PayPeriod, Emp."No.", P10AllowanceType::PAYE);
                end;
            until Emp.Next() = 0;
        end;
        exit(TotalPAYE);
    end;

    local procedure GetTotalGratuityPAYE(PayPeriod: Date): Decimal
    var
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        TotalPAYE: Decimal;
    begin
        TotalPAYE := 0;
        PayrollTransactionCode.Reset();
        PayrollTransactionCode.SetRange("Special Transactions", PayrollTransactionCode."Special Transactions"::"PAYE on Gratuity");
        if PayrollTransactionCode.FindFirst() then begin
            PayrollPeriodTransaction.Reset();
            PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
            PayrollPeriodTransaction.SetRange("Transaction Code", PayrollTransactionCode."Transaction Code");
            if PayrollPeriodTransaction.FindSet() then begin
                repeat
                    TotalPAYE += PayrollPeriodTransaction.Amount;
                until PayrollPeriodTransaction.Next() = 0;
            end;
        end;
        exit(TotalPAYE);
    end;

    local procedure GetTotalFringeBenefitTax(PayPeriod: Date): Decimal
    var
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        TotalFringeBenefitTax: Decimal;
    begin
        TotalFringeBenefitTax := 0;
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
        PayrollPeriodTransaction.SetRange("P10 Allowance Type", PayrollPeriodTransaction."P10 Allowance Type"::"Fringe Benefit");
        if PayrollPeriodTransaction.FindSet() then begin
            repeat
                TotalFringeBenefitTax += PayrollPeriodTransaction.Amount;
            until PayrollPeriodTransaction.Next() = 0;
        end;
        exit(TotalFringeBenefitTax);
    end;

    local procedure GetTotalHousingLevy(PayPeriod: Date; var ContributingMembersHousingLevy: Integer): Decimal
    var
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        TotalHousingLevy: Decimal;
    begin
        TotalHousingLevy := 0;
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
        PayrollPeriodTransaction.SetRange("P10 Allowance Type", PayrollPeriodTransaction."P10 Allowance Type"::"Housing Levy");
        if PayrollPeriodTransaction.FindSet() then begin
            repeat
                ContributingMembersHousingLevy += 1;
                TotalHousingLevy += PayrollPeriodTransaction.Amount;
            until PayrollPeriodTransaction.Next() = 0;
        end;
        exit(TotalHousingLevy);
    end;
    Local Procedure GetP10Allowance(Payperiod: Date; EmpNo: Code[20]; AllowanceType: Enum "P10 Transaction Type") AllowanceAmount: Decimal;
        var
        PayrollTransactionCode: Record "Payroll Transaction Code";
        PayrollPeriodTransactionb: Record "Payroll Period Transaction";
        begin
        AllowanceAmount := 0;

        PayrollPeriodTransactionb.Reset();
        PayrollPeriodTransactionb.SetRange("Employee Code", EmpNo);
        PayrollPeriodTransactionb.SetRange("P10 Allowance Type", AllowanceType);
        PayrollPeriodTransactionb.SetRange("Payroll Period", PayPeriod);
        if PayrollPeriodTransactionb.FindSet() then begin
            repeat
                AllowanceAmount := AllowanceAmount + PayrollPeriodTransactionb.Amount;
            until PayrollPeriodTransactionb.Next() = 0;
        end;

    end;

    Procedure CreateExcelSheet(SheetName: Text[250]; NewBook: Boolean)
    var
    begin
        if NewBook then
            ExcelBuf.CreateNewBook(SheetName)
        else
            ExcelBuf.SelectOrAddSheet(SheetName);
        ExcelBuf.WriteSheet(SheetName, CompanyName, UserId);
        ExcelBuf.DeleteAll();
        ExcelBuf.ClearNewRow();
    end;

    Procedure CreateExcelBook(FileName: Text)
    begin
        ExcelBuf.CloseBook();
        ExcelBuf.SetFriendlyFilename(FileName);
        ExcelBuf.OpenExcel();
    end;
}
