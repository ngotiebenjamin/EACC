codeunit 52203443 "Create P10 Excell File"
{
    Permissions = TableData "Excel Buffer" = rimd;

    trigger OnRun()
    begin
    end;

    var
        Amtlen: Integer;
        Space: Text[12];
        i: Integer;
        j: Integer;
        BankAcc: Text[20];
        Amtlen2: Integer;
        Space2: Text[15];
        BankName: Text[50];
        BranchName: Text[50];
        BankCodes: Code[10];
        BranchCodes: Code[10];
        TotalNet: Decimal;
        BanknameEFT: Option "   ",NIC,CBA,EQUITY;
        TempExcelBuffer: Record "Excel Buffer" temporary;
        datestring: Text[20];
        KBABranchCode: Code[10];
        CompanyInformation: Record "Company Information";
        TESTNULL: Text;

    procedure CreateExcelSheet(SheetName: Text; NewBook: Boolean)
    begin
        if NewBook then
            TempExcelBuffer.CreateNewBook(SheetName)
        else
            TempExcelBuffer.SelectOrAddSheet(SheetName);
        TempExcelBuffer.WriteSheet(SheetName, CompanyName, UserId);
        TempExcelBuffer.DeleteAll();
        TempExcelBuffer.ClearNewRow();
    end;

    procedure GenerateP10Header()
    begin
        TempExcelBuffer.AddColumn('PIN', False, '', True, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Name', False, '', True, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('ResidentialStatus', False, '', True, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('TypeOfEmployee', False, '', True, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('BasicSalary', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('HouseAllowance', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('TransportAllowance', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('LeavePay', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('OverTimeAllowance', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('DirectorsFee', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('LumpSumPay', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('OtherAllowance', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('TotalCashPay', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('ValueofCashBenefit', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('OtherNonCashBenefit', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('TotalNonCashBenefit', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('GlobalIncome', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('TypeofHousing', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('RentofHouse', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('ComputedRentofHouse', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('RentRecoveredFromEmployee', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('NetValueofHouse', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('TotalGrossPay', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('"_30%CashPay"', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('ActualContribution', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('PermissibleLimit', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('MortgageInterest', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('DepositOnHomeOwnership', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('"AmountOfBenefit(0)"', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('TaxablePay', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('TaxPayable', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('MonthlyPersonalRelief', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('AmountOfInsurance', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('PAYETax', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('SelfAssesedPAYETax', false, '', true, false, false, '', TempExcelBuffer."Cell Type"::Text);
    end;

    procedure FnMakeExcelHeader()
    var
        BlankFiller: Text[250];
        SheetName: Text;
    begin
        SheetName := 'Sheet1';
        TempExcelBuffer.CreateNewBook(SheetName);
        TempExcelBuffer.WriteSheet(SheetName, CompanyName, UserId);
        TempExcelBuffer.DeleteAll();
        TempExcelBuffer.ClearNewRow();
        FnEnterCell(1, 1, 'PIN', '', true);
        FnEnterCell(1, 2, 'Name', '', true);
        FnEnterCell(1, 3, 'Residential Status', '', true);
        FnEnterCell(1, 4, 'Type of Employee', '', true);
        FnEnterCell(1, 5, 'Basic Salary', '', true);
        FnEnterCell(1, 6, 'House Allowance', '', true);
        FnEnterCell(1, 7, 'Transport Allowance', '', true);
        FnEnterCell(1, 8, 'Leave Pay', '', true);
        FnEnterCell(1, 9, 'Over Time Allowance', '', true);
        FnEnterCell(1, 10, 'Directors Fee', '', true);
        FnEnterCell(1, 11, 'Lump Sum Payment If any', '', true);
        FnEnterCell(1, 12, 'Other Allowance', '', true);
        FnEnterCell(1, 13, 'Total Cash Pay(A)', '', true);
        FnEnterCell(1, 14, 'Value Of Car Benefit', '', true);
        FnEnterCell(1, 15, 'Other Non Cash Benefit', '', true);
        FnEnterCell(1, 16, 'Total Non Cash Benefit', '', true);
        FnEnterCell(1, 17, 'Global Income', '', true);
        FnEnterCell(1, 18, 'Type of Housing', '', true);
        FnEnterCell(1, 19, 'Rent of House/Market Value', '', true);
        FnEnterCell(1, 20, 'Computed Rent of House', '', true);
        FnEnterCell(1, 21, 'Rent Recovered from Employee', '', true);
        FnEnterCell(1, 22, 'Net Value of House', '', true);
        FnEnterCell(1, 23, 'Total Gross Pay', '', true);
        FnEnterCell(1, 24, '30% of Cash Pay', '', true);
        FnEnterCell(1, 25, 'Actual Contribution', '', true);
        FnEnterCell(1, 26, 'Permissible Limit', '', true);
        FnEnterCell(1, 27, 'Mortgage Interest', '', true);
        FnEnterCell(1, 28, 'Deposit on Home Ownership', '', true);
        FnEnterCell(1, 29, 'Amount of Benefit(0)', '', true);
        FnEnterCell(1, 30, 'Taxable Pay', '', true);
        FnEnterCell(1, 31, 'Tax Payable', '', true);
        FnEnterCell(1, 32, 'Monthly Personel', '', true);
        FnEnterCell(1, 33, 'Amount of Insurance', '', true);
        FnEnterCell(1, 34, 'PAYE Tax', '', true);
        FnEnterCell(1, 35, 'Self Assesed PAYE Tax', '', true);
    end;

    local procedure FnEnterCell(RowNo: Integer; ColumnNo: Integer; CellValue: Text[250]; NumberFormat: Text[30]; Bold: Boolean)
    begin
        TempExcelBuffer.Init;
        TempExcelBuffer.Validate("Row No.", RowNo);
        TempExcelBuffer.Validate("Column No.", ColumnNo);
        if NumberFormat <> '' then begin
            TempExcelBuffer."Cell Type" := TempExcelBuffer."Cell Type"::Number;
            TempExcelBuffer.NumberFormat := NumberFormat;
        end else
            TempExcelBuffer."Cell Type" := TempExcelBuffer."Cell Type"::Text;
        TempExcelBuffer."Cell Value as Text" := CellValue;

        TempExcelBuffer.Bold := Bold;
        TempExcelBuffer.Insert;
    end;

    procedure FnOpenExcelFile(SheetName: Text; FileName: Text)
    begin
        //TempExcelBuffer.CreateBookAndOpenExcel('', SheetName, Text001, CompanyName, UserId);
        TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename(SheetName);
        TempExcelBuffer.OpenExcel();
    end;

    procedure FnCreateExcelLines(PIN: Code[20]; Name: Text; ResidentialStatus: Text; TypeOfEmployee: Text; BasicSalary: Text; HouseAllowance: Text; TransportAllowance: Text; LeavePay: Text; OverTimeAllowance: Text; DirectorsFee: Text; LumpSumPay: Text; OtherAllowance: Text; TotalCashPay: Text; ValueofCashBenefit: Text; OtherNonCashBenefit: Text; TotalNonCashBenefit: Text; GlobalIncome: Text; TypeofHousing: Text; RentofHouse: Text; ComputedRentofHouse: Text; RentRecoveredFromEmployee: Text; NetValueofHouse: Text; TotalGrossPay: Text; "_30%CashPay": Text; ActualContribution: Text; PermissibleLimit: Text; MortgageInterest: Text; DepositOnHomeOwnership: Text; "AmountOfBenefit(0)": Text; TaxablePay: Text; TaxPayable: Text; MonthlyPersonalRelief: Text; AmountOfInsurance: Text; PAYETax: Text; SelfAssesedPAYETax: Text; RowNo: Integer)
    var
        CellFormat: Text;
        SheetName: Text;
    begin
        TotalCashPay := ' ';
        TotalNonCashBenefit := ' ';
        RentofHouse := ' ';
        RentRecoveredFromEmployee := ' ';
        NetValueofHouse := ' ';
        TotalGrossPay := ' ';
        "_30%CashPay" := ' ';
        PermissibleLimit := ' ';
        "AmountOfBenefit(0)" := ' ';
        TaxablePay := ' ';
        TaxPayable := ' ';
        PAYETax := ' ';

        if ActualContribution = '0' then
            ActualContribution := ' ';
        if MonthlyPersonalRelief = '0' then
            MonthlyPersonalRelief := ' ';
        if TypeOfEmployee = 'Secondary Employee' then begin
            MortgageInterest := ' ';
            DepositOnHomeOwnership := ' ';
        end;
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn(PIN, False, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn(Name, False, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn(ResidentialStatus, False, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn(TypeOfEmployee, False, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn(BasicSalary, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(HouseAllowance, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(TransportAllowance, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(LeavePay, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(OverTimeAllowance, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(DirectorsFee, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(LumpSumPay, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(OtherAllowance, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(TotalCashPay, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(ValueofCashBenefit, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(OtherNonCashBenefit, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(TotalNonCashBenefit, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(GlobalIncome, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(TypeofHousing, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(RentofHouse, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(ComputedRentofHouse, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(RentRecoveredFromEmployee, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(NetValueofHouse, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(TotalGrossPay, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn("_30%CashPay", false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(ActualContribution, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(PermissibleLimit, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(MortgageInterest, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(DepositOnHomeOwnership, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn("AmountOfBenefit(0)", false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(TaxablePay, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(TaxPayable, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(MonthlyPersonalRelief, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(AmountOfInsurance, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(PAYETax, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(SelfAssesedPAYETax, false, '', false, false, false, CellFormat, TempExcelBuffer."Cell Type"::Number);
    end;

    procedure FnCreateExcelLinesTotal(EmpNo: Code[20]; EmpName: Text; BankName: Text; BranchName: Text; BranchCode: Text; AccNo: Text; NetPay: Decimal; RowNo: Integer)
    begin
        FnEnterCell(RowNo, 1, EmpNo, '', false);
        FnEnterCell(RowNo, 2, EmpName, '', false);
        FnEnterCell(RowNo, 3, BankName, '', false);
        FnEnterCell(RowNo, 4, BranchName, '', false);
        FnEnterCell(RowNo, 5, BranchCode, '', false);
        FnEnterCell(RowNo, 6, AccNo, '', false);
        FnEnterCell(RowNo, 7, Format(NetPay), '0.00', false);
    end;

    procedure FnMakeExcelHeaderFMS()
    var
        BlankFiller: Text[250];
    begin
        FnEnterCell(1, 1, 'Posting Date', '', true);
        FnEnterCell(1, 2, 'Document Type', '', true);
        FnEnterCell(1, 3, 'Document No', '', true);
        FnEnterCell(1, 4, 'Account Type', '', true);
        FnEnterCell(1, 5, 'Account Number', '', true);
        FnEnterCell(1, 6, 'Fund Code', '', true);
        FnEnterCell(1, 7, 'Speed Key Code', '', true);
        FnEnterCell(1, 8, 'Activity Code', '', true);
        FnEnterCell(1, 9, 'Line Item Code', '', true);
        FnEnterCell(1, 10, 'Location Code', '', true);
        FnEnterCell(1, 11, 'PIBUDHLD', '', true);
        FnEnterCell(1, 12, 'Payroll Number', '', true);
        FnEnterCell(1, 13, 'RESTRICTIONS', '', true);
        FnEnterCell(1, 14, 'SUBAWARD', '', true);
        FnEnterCell(1, 15, 'Blank', '', true);
        FnEnterCell(1, 16, 'External Document Number', '', true);
        FnEnterCell(1, 17, 'Description (Details)', '', true);
        FnEnterCell(1, 18, 'Budget Plan Number', '', true);
        FnEnterCell(1, 19, 'Allocation No', '', true);
        FnEnterCell(1, 20, 'Balancing Account Type', '', true);
        FnEnterCell(1, 21, 'Balancing Account Number', '', true);
        FnEnterCell(1, 22, 'Applies To Document Type', '', true);
        FnEnterCell(1, 23, 'Applies To Document Number', '', true);
        FnEnterCell(1, 24, 'Amount Local currency', '', true);
        FnEnterCell(1, 25, 'Currency Factor', '', true);
    end;

    procedure FnMakeExcelLinesFMS(PostingDate: Text; DocumentType: Text; DocNo: Text; AccountType: Text; AccountNumber: Text; FundCode: Text; SpeedKeyCode: Text; ActivityCode: Text; LineItemCOde: Text; LocationCode: Text; PIBUDHLD: Text; PayrollNumber: Text; RESTRICTIONS: Text; SUBAWARD: Text; Blank: Text; ExternalDocNo: Text; Description: Text; BudgetPlanNo: Text; AllocationNo: Text; BalancingAccountType: Text; BalancingAccountNu: Text; AppliesToDocType: Text; AppliesToDocNo: Text; AmountLocalCurrency: Text; CurrencyFactor: Text; RowNo: Integer)
    var
        BlankFiller: Text[250];
    begin
        FnEnterCell(RowNo, 1, PostingDate, '', true);
        FnEnterCell(RowNo, 2, DocumentType, '', true);
        FnEnterCell(RowNo, 3, DocNo, '', true);
        FnEnterCell(RowNo, 4, AccountType, '', true);
        FnEnterCell(RowNo, 5, AccountNumber, '', true);
        FnEnterCell(RowNo, 6, FundCode, '', true);
        FnEnterCell(RowNo, 7, SpeedKeyCode, '', true);
        FnEnterCell(RowNo, 8, ActivityCode, '', true);
        FnEnterCell(RowNo, 9, LineItemCOde, '', true);
        FnEnterCell(RowNo, 10, LocationCode, '', true);
        FnEnterCell(RowNo, 11, PIBUDHLD, '', true);
        FnEnterCell(RowNo, 12, PayrollNumber, '', true);
        FnEnterCell(RowNo, 13, RESTRICTIONS, '', true);
        FnEnterCell(RowNo, 14, SUBAWARD, '', true);
        FnEnterCell(RowNo, 15, Blank, '', true);
        FnEnterCell(RowNo, 16, ExternalDocNo, '', true);
        FnEnterCell(RowNo, 17, Description, '', true);
        FnEnterCell(RowNo, 18, BudgetPlanNo, '', true);
        FnEnterCell(RowNo, 19, AllocationNo, '', true);
        FnEnterCell(RowNo, 20, BalancingAccountType, '', true);
        FnEnterCell(RowNo, 21, BalancingAccountNu, '', true);
        FnEnterCell(RowNo, 22, AppliesToDocType, '', true);
        FnEnterCell(RowNo, 23, AppliesToDocNo, '', true);
        FnEnterCell(RowNo, 24, AmountLocalCurrency, '0.00', true);
        FnEnterCell(RowNo, 25, CurrencyFactor, '0.00', true);
    end;
}

