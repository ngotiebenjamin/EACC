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
        TempExcelBuffer: Record "Excel Buffer" temporary;
        ExcelBuf: Record "Excel Buffer" temporary;
         CompanyInformation: Record "Company Information";
         RowNo: Integer;
        ColNo: Integer;
        LineNo: Integer;
        MaxRowNo: Integer;
        P10AllowanceType: Option " ",House,Transport,Leave,"Over Time","Directors Fee";

        Procedure CreateP10(PayPeriod: Date)
        var
        ExcelFileName: Text[250];
        begin
            ExcelFileName := StrSubstNo('P10 Report %1', Format(PayPeriod, 0, '<Month Text,3> <Year4>'));
            CreateBasicInfoSheet(PayPeriod);

            CreateEmployeeDetailsSheet(PayPeriod);
            ExcelBuf.CreateNewBook(ExcelFileName);
            ExcelBuf.CloseBook();
            ExcelBuf.SetFriendlyFilename(ExcelFileName);
            ExcelBuf.OpenExcel();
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
     
        ExcelBuf.NewRow();
        RowNo := RowNo + 1;
        ExcelBuf.EnterCell(ExcelBuf,RowNo,ExcelBuf."Column No.",'Section A: Return Information',true,false,false);
        ExcelBuf.NewRow();
        RowNo := RowNo + 1;
        ExcelBuf.EnterCell(ExcelBuf,RowNo,1,'Employers Personal Identification Number*',false,false,false);
        ExcelBuf.EnterCell(ExcelBuf,RowNo,2,CompanyInformation."VAT Registration No.",false,false,false);
        RowNo := RowNo + 1;
        ExcelBuf.EnterCell(ExcelBuf,RowNo,1,'Type of Return*',false,false,false);
        ExcelBuf.EnterCell(ExcelBuf,RowNo,2,'Original',false,false,false);
        RowNo := RowNo + 1;
        ExcelBuf.EnterCell(ExcelBuf,RowNo,1,'Entity Type*',false,false,false);
        ExcelBuf.EnterCell(ExcelBuf,RowNo,2,'Head Office',false,false,false);
        RowNo := RowNo + 1;
        ExcelBuf.EnterCell(ExcelBuf,RowNo,1,'Return Period From*',false,false,false);
        ExcelBuf.EnterCell(ExcelBuf,RowNo,2,Format(PayPeriod),false,false,false);
        RowNo := RowNo + 1;
        ExcelBuf.EnterCell(ExcelBuf,RowNo,1,'Return Period To*',false,false,false);
        ExcelBuf.EnterCell(ExcelBuf,RowNo,2,Format(EndMonth),false,false,false);
        ExcelBuf.WriteSheet('A_Basic_Info','','');
        end;

        local Procedure CreateEmployeeDetailsSheet(PayPeriod: Date)
        var
        EndMonth: Date;
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        Emp: Record Employee;
        PayrollSalary: Record "Payroll Salary Card";
        CellType: Option Number,Text,Date,Time;
        begin
            ExcelBuf.SelectOrAddSheet('B_Employee_Details');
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
            ExcelBuf.AddColumn('Self Assessed PAYE Tax (Ksh)',false,'',true,false,false,'', CellType::Text);
            RowNo := 0;
            Emp.Reset();
            Emp.SetRange("Pay Period Filter",PayPeriod);
            if Emp.FindSet() then begin
                repeat
                Emp.CalcFields("Net Pay");
                if Emp."Net Pay" <> 0 then begin
                    RowNo := RowNo + 1;
                    ExcelBuf.NewRow();
                    ExcelBuf.EnterCell(ExcelBuf,ExcelBuf."Row No.",1,'Section B: Employee Details',true,false,false);
                    ExcelBuf.NewRow();
                   
                end;
                until Emp.Next() = 0;
            end;
        End;
         Local Procedure GetP10Allowance(Payperiod: Date;EmpNo: Code[20])AllowanceAmount:Decimal;
        var
        PayrollPeriodTransactionb: Record "Payroll Period Transaction";
        begin
        end;
        Local Procedure GetP10Allowance(Payperiod: Date;EmpNo: Code[20];AllowanceType: Option " ",House,Transport,Leave,"Over Time","Directors Fee")AllowanceAmount:Decimal;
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

}
