codeunit 52203503 "Data Share"
{
    trigger OnRun()
    begin

    end;

    var
        ExcelBuf: Record "Excel Buffer" temporary;
        outStreamReport: OutStream;
        inStreamReport: InStream;
        Parameters: Text;
        tempBlob: Codeunit "Temp Blob";

        MaxCol: Integer;
        BatchName: Code[10];
        FileName: Text[100];
        SheetName: Text[100];
        UploadExcelMsg: Label 'Please Choose the Excel file.';
        NoFileFoundMsg: Label 'No Excel file found!';
        BatchISBlankMsg: Label 'Batch name is blank';
        ExcelImportSucess: Label 'Excel is successfully imported.';

    procedure ExportPayrollEmployeeTransactionTemplate()
    var
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
    begin
        PayrollEmployeeTransaction.Reset();
        ExcelBuf.Reset();
        ExcelBuf.DeleteAll();
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Payroll Transactions', false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn(PayrollEmployeeTransaction.FieldCaption("Transaction Code"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(PayrollEmployeeTransaction.FieldCaption("Employee Code"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(PayrollEmployeeTransaction.FieldCaption("Period Month"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(PayrollEmployeeTransaction.FieldCaption("Period Year"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(PayrollEmployeeTransaction.FieldCaption("Amount"), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn(PayrollEmployeeTransaction.FieldCaption(Balance), false, '', true, false, false, '', ExcelBuf."Cell Type"::Text);


        ExcelBuf.CreateNewBook('Payroll Transactions');
        ExcelBuf.WriteSheet('Payroll Transactions', CompanyName, UserId);
        ExcelBuf.CloseBook();
        ExcelBuf.SetFriendlyFilename(StrSubstNo('PayrollTransactions %1', CurrentDateTime));
        ExcelBuf.OpenExcel();
    end;

    procedure ReadExcelSheet()
    var
        FileMgt: Codeunit "File Management";
        IStream: InStream;
        FromFile: Text[100];
    begin
        UploadIntoStream(UploadExcelMsg, '', '', FromFile, IStream);
        if FromFile <> '' then begin
            FileName := FileMgt.GetFileName(FromFile);
            SheetName := ExcelBuf.SelectSheetsNameStream(IStream);
        end else
            Error(NoFileFoundMsg);
        ExcelBuf.Reset();
        ExcelBuf.DeleteAll();
        ExcelBuf.OpenBookStream(IStream, SheetName);
        ExcelBuf.ReadSheet();

    end;

    procedure ImportPayrollEmployeeTransaction(PayrollEmployeeTransaction: Record "Payroll Employee Transaction")
    var
        RowNo: Integer;
        ColNo: Integer;
        LineNo: Integer;
        MaxRowNo: Integer;
        PWRecRef: RecordRef;
        FieldRecRef: FieldRef;
        empCode: Code[20];
        TransactionCode: Code[20];
        PeriodMonth: Integer;
        PeriodYear: Integer;
        PayrollEmployeeTransactionb: Record "Payroll Employee Transaction";
    begin
        RowNo := 0;
        ColNo := 0;
        MaxRowNo := 0;
        LineNo := 0;


        ExcelBuf.Reset();
        if ExcelBuf.FindLast() then begin
            MaxRowNo := ExcelBuf."Row No.";
        end;
        PWRecRef.Open(Database::"Payroll Employee Transaction");
        for RowNo := 3 to MaxRowNo do begin
            empCode := '';
            TransactionCode := '';
            PeriodMonth := 0;
            PeriodYear := 0;
            empCode := GetValueAtCell(RowNo, 2);
            TransactionCode := GetValueAtCell(RowNo, 1);
            PeriodMonth := GetValueAtCellAsNo(RowNo, 3);
            PeriodYear := GetValueAtCellAsNo(RowNo, 4);
            PayrollEmployeeTransactionb.Reset();
            PayrollEmployeeTransactionb.SetRange("Employee Code", empCode);
            PayrollEmployeeTransactionb.SetRange("Transaction Code", TransactionCode);
            PayrollEmployeeTransactionb.SetRange("Period Month", PeriodMonth);
            PayrollEmployeeTransactionb.SetRange("Period Year", PeriodYear);
            if PayrollEmployeeTransactionb.FindFirst() then begin
                PayrollEmployeeTransactionb.Validate("Amount", GetValueAtCellAsNo(RowNo, 4));
                PayrollEmployeeTransactionb.Validate(Balance, GetValueAtCellAsNo(RowNo, 5));
                PayrollEmployeeTransactionb.Modify(true);
            end else begin
                PayrollEmployeeTransactionb.Init();
                PayrollEmployeeTransactionb.Validate("Transaction Code", TransactionCode);
                PayrollEmployeeTransactionb.Validate("Employee Code", empCode);
                PayrollEmployeeTransactionb.Validate("Period Month", PeriodMonth);
                PayrollEmployeeTransactionb.Validate("Period Year", PeriodYear);
                PayrollEmployeeTransactionb.Validate("Payroll Period",DMY2Date(01, PeriodMonth, PeriodYear));
                PayrollEmployeeTransactionb.Validate("Amount", GetValueAtCellAsNo(RowNo, 4));
                PayrollEmployeeTransactionb.Validate(Balance, GetValueAtCellAsNo(RowNo, 5));
                PayrollEmployeeTransactionb.Insert(true);
            end;            
        end;
        Message(ExcelImportSucess);
    end;

    local procedure GetValueAtCell(RowNo: Integer; ColNo: Integer): Text
    begin

        ExcelBuf.Reset();
        If ExcelBuf.Get(RowNo, ColNo) then
            exit(ExcelBuf."Cell Value as Text")
        else
            exit('');
    end;
    local procedure GetValueAtCellAsNo(RowNo: Integer; ColNo: Integer): Decimal
    var
        TempDecimal: Decimal;
    begin
        TempDecimal := 0;
        ExcelBuf.Reset();
        If ExcelBuf.Get(RowNo, ColNo) then begin
            Evaluate(TempDecimal, ExcelBuf."Cell Value as Text");
            exit(TempDecimal);
        end
        else
            exit(0);
    end;
    local procedure GetValueAtCellAsDate(RowNo: Integer; ColNo: Integer): Date
    var
        TempDate: Date;
    begin
        TempDate := 0D;
        ExcelBuf.Reset();
        If ExcelBuf.Get(RowNo, ColNo) then begin
            Evaluate(TempDate, ExcelBuf."Cell Value as Text");
            exit(TempDate);
        end
        else
            exit(0D);
    end;

}
