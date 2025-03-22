codeunit 52203442 "Create NetPay File"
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
        FnEnterCell(1, 1, 'Employee Name', '', true);
        FnEnterCell(1, 2, 'Employee Account No', '', true);
        FnEnterCell(1, 3, 'Net Amount', '', true);
        FnEnterCell(1, 4, 'Bank Name', '', true);
        FnEnterCell(1, 5, 'Bank Code', '', true);
        FnEnterCell(1, 6, 'Period', '', true);
        FnEnterCell(1, 7, 'Bank Account No', '', true);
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

    procedure FnCreateExcelLines(EmpNo: Code[50]; EmployeeName: Text; BankName: Code[100]; AccountNo: Code[100]; BankCode: Code[100]; NetPay: Text; PayPeriod: Text; RowNo: Integer)
    begin
        FnEnterCell(RowNo, 1, EmpNo, '', false);
        FnEnterCell(RowNo, 2, EmployeeName, '', false);
        FnEnterCell(RowNo, 3, BankName, '', false);
        FnEnterCell(RowNo, 4, AccountNo, '', false);
        FnEnterCell(RowNo, 5, BankCode, '', false);
        FnEnterCell(RowNo, 6, Format(NetPay), '0.00', false);
        FnEnterCell(RowNo, 7, PayPeriod, '', false);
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


    procedure FnCreateBookExcelFile(SheetName: Text; FileName: Text)
    var
        Text001: Label 'GIFI';
    begin
        TempExcelBuffer.CreateNewBook(FileName);
        TempExcelBuffer.WriteSheet(SheetName, CompanyName, UserId);
        TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename((FileName));
        TempExcelBuffer.OpenExcel();
    end;
}

