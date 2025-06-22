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
                    Emp.CalcFields("Net Pay", "Basic Pay", "Gross Pay");
                    if Emp."Net Pay" <> 0 then begin
                        ExcelBuf.NewRow();
                        ExcelBuf.AddColumn(Emp."KRA Number", false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                        ExcelBuf.AddColumn(Emp.FullName(), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                        ExcelBuf.AddColumn('Resident', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                        ExcelBuf.AddColumn(Format(Emp."Type of Employee"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                        ExcelBuf.AddColumn(Format(Emp."Basic Pay"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::House)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::Transport)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::Leave)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Over Time")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Directors Fee")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Lump Sum Payment")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Other Allowance")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        CarBenefit := 0;
                        OtherNonCashBenefit := 0;
                        CarBenefit := GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Car Benefit");
                        OtherNonCashBenefit := GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Non-Cash Benefit");
                        TotalNonCashBenefits := CarBenefit + OtherNonCashBenefit;
                        ExcelBuf.AddColumn(Format(Emp."Gross Pay" - TotalNonCashBenefits), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(CarBenefit), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(OtherNonCashBenefit), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(CarBenefit + OtherNonCashBenefit), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(0), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(0), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                        ExcelBuf.AddColumn(Format(0), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(0), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(0), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(0), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(Emp."Gross Pay"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Health Insurance")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Pension Contribution")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Post Retirement Medical Scheme")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Mortgage Interest")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Housing Levy")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(0), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(Emp."Taxable Pay"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Tax Charged")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Personal Relief")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Insurance Relief")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::PAYE)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                        ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::PAYE)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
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
    begin
        EndMonth := CalcDate('CM', PayPeriod);
        ExcelBuf.NewRow();
        ExcelBuf.NewRow();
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
        ExcelBuf.AddColumn('Global Income (In case of non full time service director) (ksh) (E)', false, '', true, false, false, '', CellType::Text);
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
        ExcelBuf.AddColumn('Amount of Benefit (O) = (K + M)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Amount of Benefit (O) =(Lower of J,K,L+M)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Taxable Pay (Kshs) (P) = (I - J  - L  - N - O)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Tax Payable (Kshs) (R) = (Q)* Slab Rate', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Monthly Personal Relief (Ksh) (R)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Amount of Insurance Relief (Total of "Amount of Insurance Relief" from E_Computation_Of_Insurance_Relief) (S)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('PAYE Tax(Ksh)(U) = (R-S-T-N)', false, '', true, false, false, '', CellType::Text);
        ExcelBuf.AddColumn('Self Assessed PAYE Tax (Ksh)', false, '', true, false, false, '', CellType::Text);
        Emp.Reset();
        Emp.SetRange(Disabled, true);
        Emp.SetFilter("Exemption Certificate Number", '<>%1', '');
        Emp.SetRange("Pay Period Filter", PayPeriod);
        if Emp.FindSet() then begin
            repeat
                Emp.CalcFields("Net Pay", "Basic Pay", "Gross Pay");
                if Emp."Net Pay" <> 0 then begin
                    ExcelBuf.NewRow();
                    ExcelBuf.AddColumn(Emp."KRA Number", false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Emp.FullName(), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn('Resident', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(Emp."Type of Employee"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Emp."Exemption Certificate Number", false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(Emp."Basic Pay"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::House)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::Transport)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::Leave)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Over Time")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Directors Fee")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Lump Sum Payment")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Other Allowance")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    CarBenefit := 0;
                    OtherNonCashBenefit := 0;
                    CarBenefit := GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Car Benefit");
                    OtherNonCashBenefit := GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Non-Cash Benefit");
                    TotalNonCashBenefits := CarBenefit + OtherNonCashBenefit;
                    ExcelBuf.AddColumn(Format(Emp."Gross Pay" - TotalNonCashBenefits), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(CarBenefit), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(OtherNonCashBenefit), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(CarBenefit + OtherNonCashBenefit), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(0), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(0), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                    ExcelBuf.AddColumn(Format(0), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(0), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(0), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(0), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(Emp."Gross Pay"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Health Insurance")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Pension Contribution")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Post Retirement Medical Scheme")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Mortgage Interest")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Housing Levy")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(0), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(Emp."Gross Pay"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Tax Charged")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Personal Relief")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::"Insurance Relief")), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::PAYE)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                    ExcelBuf.AddColumn(Format(GetP10Allowance(PayPeriod, Emp."KRA Number", P10AllowanceType::PAYE)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                end;
            until Emp.Next() = 0;
        end;
        CreateExcelSheet('C_Disabled_Employee_Details', false);
    end;


    Local Procedure ComputationofCarBenefit(Payperiod: Date)
    var
        EndMonth: Date;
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
                ExcelBuf.AddColumn(Emp."KRA Number", false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Date);
                ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Date);
                ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Date);
                ExcelBuf.AddColumn(PayrollPeriodTransaction.Amount, false, '', true, false, false, '', ExcelBuf."Cell Type"::Number);
            until PayrollPeriodTransaction.Next() = 0;
        end;
        CreateExcelSheet('E_Computation_Of_Insurance_Relief', false);
    end;

    local Procedure LumpsumPaymentSheet(PayPeriod: Date)
    var
        EndMonth: Date;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        Emp: Record Employee;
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
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Payroll Period", PayPeriod);
        PayrollPeriodTransaction.SetRange("P10 Allowance Type", P10AllowanceType::"Lump Sum Payment");
        if PayrollPeriodTransaction.FindSet() then begin
            repeat
                Emp.Get(PayrollPeriodTransaction."Employee Code");
                ExcelBuf.NewRow();
                ExcelBuf.AddColumn(Emp."KRA Number", false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Emp.FullName(), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Format(Emp."Contract Start Date"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Format(Emp."Contract End Date"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Format(Date2DMY(Today, 3)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Format(Date2DMY(Today, 3)), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(Format(PayrollPeriodTransaction.Amount), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn('', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);

            until PayrollPeriodTransaction.Next() = 0;
        end;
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
        ExcelBuf.AddColumn('Total Gross Pay (Ksh) (I) =(A + D + E + H)', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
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
        if Emp.FindSet() then begin
            repeat
              if Emp."Net Pay" <> 0 then begin
                Emp.CalcFields("Gross Pay","Net Pay","Basic Pay");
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
                    ExcelBuf.AddColumn(Format(Emp."Gross Pay"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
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

    Local Procedure GetP10Allowance(Payperiod: Date; EmpNo: Code[20]; AllowanceType: Enum "P10 Transaction Type") AllowanceAmount: Decimal;
        var
        PayrollTransactionCode: Record "Payroll Transaction Code";
        PayrollPeriodTransactionb: Record "Payroll Period Transaction";
        begin
            AllowanceAmount := 0;
            PayrollTransactionCode.Reset();
            PayrollTransactionCode.SetRange("P10 Allowance Type",AllowanceType);
            if PayrollTransactionCode.FindSet() then begin
                repeat
                    PayrollPeriodTransactionb.Reset();
                    PayrollPeriodTransactionb.SetRange("Employee Code",EmpNo);
                    PayrollPeriodTransactionb.SetRange("Transaction Code",PayrollTransactionCode."Transaction Code");
                    PayrollPeriodTransactionb.SetRange("Payroll Period",PayPeriod);
                    if PayrollPeriodTransactionb.FindSet() then begin
                        repeat
                            AllowanceAmount := AllowanceAmount + PayrollPeriodTransactionb.Amount;
                        until PayrollPeriodTransactionb.Next() = 0;
                    end;
                until PayrollTransactionCode.Next() = 0;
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
