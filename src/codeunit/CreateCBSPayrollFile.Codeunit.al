codeunit 52203440 "Create CBS Payroll File"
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
        ExcelBuf: Record "Excel Buffer" temporary;
        TotalNet: Decimal;
        BanknameEFT: Option "   ",NIC,CBA,EQUITY;
        TempExcelBuffer: Record "Excel Buffer" temporary;
        datestring: Text[20];
        KBABranchCode: Code[10];
        CompanyInformation: Record "Company Information";
        TESTNULL: Text;

    procedure FnMakeExcelHeader()
    var
        BlankFiller: Text[250];
    begin

        FnEnterCell(1, 1, 'File Type', '', true);
        FnEnterCell(1, 2, 'Serial Num', '', true);
        FnEnterCell(1, 3, 'Payroll Num', '', true);
        FnEnterCell(1, 4, 'Amount', '', true);
        FnEnterCell(1, 5, 'Account No', '', true);
        FnEnterCell(1, 6, 'Remarks', '', true);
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
    var
        Text001: Label 'GIFI';
    begin
        //TempExcelBuffer.CreateBookAndOpenExcel('',SheetName,Text001,CompanyName,UserId);
    end;

    procedure FnCreateExcelLines(FileType: Code[20]; SerialNo: Text; PayrollNum: Text; Amount: Decimal; AccountNum: Text; Remarks: Text; RowNo: Integer)
    begin
        FnEnterCell(RowNo, 1, FileType, '', false);
        FnEnterCell(RowNo, 2, SerialNo, '', false);
        FnEnterCell(RowNo, 3, PayrollNum, '0.00', false);
        FnEnterCell(RowNo, 4, Format(Amount), '', false);
        FnEnterCell(RowNo, 5, AccountNum, '', false);
        FnEnterCell(RowNo, 6, Remarks, '', false);
    end;
}

