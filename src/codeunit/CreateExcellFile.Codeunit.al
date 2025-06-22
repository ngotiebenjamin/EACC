codeunit 52203441 "Create Excell File"
{
    Permissions = TableData "Excel Buffer" = rimd;

    trigger OnRun()
    begin

        FnGetEmployeesWithChanges(Today);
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
        FnEnterCell(1, 1, 'Staff No.', '', true);
        FnEnterCell(1, 2, 'Name', '', true);
        FnEnterCell(1, 3, 'Net Pay', '', true);
        FnEnterCell(1, 4, 'Bank', '', true);
        FnEnterCell(1, 5, 'Branch', '', true);
        FnEnterCell(1, 6, 'Code', '', true);
        FnEnterCell(1, 7, 'Account Number', '', true);
    end;

    procedure FnEnterCell(RowNo: Integer; ColumnNo: Integer; CellValue: Text[250]; NumberFormat: Text[30]; Bold: Boolean)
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
        //TempExcelBuffer.CreateBookAndOpenExcel('', SheetName, Text001, CompanyName, UserId);
    end;

    procedure FnCreateExcelLines(EmpNo: Code[20]; EmpName: Text; BankName: Text; BranchName: Text; BranchCode: Text; AccNo: Text; NetPay: Decimal; RowNo: Integer)
    begin
        FnEnterCell(RowNo, 1, EmpNo, '', false);
        FnEnterCell(RowNo, 2, EmpName, '', false);
        FnEnterCell(RowNo, 3, Format(NetPay), '0.00', false);
        FnEnterCell(RowNo, 4, BankName, '', false);
        FnEnterCell(RowNo, 5, BranchName, '', false);
        FnEnterCell(RowNo, 6, BranchCode, '', false);
        FnEnterCell(RowNo, 7, AccNo, '', false);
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

    procedure FnCreateStandard(datestringLocal: Text; BankCodesLocal: Code[20]; BranchCodesLocal: Code[20]; AccountNoLocal: Code[30]; AmountLocal: Text; NameLocal: Text; RowNo: Integer; "DocNo.": Code[50])
    begin
        FnEnterCell(RowNo, 1, BankCodesLocal + BranchCodesLocal, '', false);
        FnEnterCell(RowNo, 2, datestringLocal, '', false);
        FnEnterCell(RowNo, 3, NameLocal, '', false);
        //FnEnterCell(RowNo,4,BranchCodesLocal,'',FALSE);
        FnEnterCell(RowNo, 4, AccountNoLocal, '', false);
        FnEnterCell(RowNo, 5, 'PAYMENT', '', false);
        FnEnterCell(RowNo, 6, Format(AmountLocal), '0.00', false);
        FnEnterCell(RowNo, 7, "DocNo.", '', false);
    end;

    local procedure "*********Medical Scheme Members**********"()
    begin
    end;

    local procedure FnCreateHeaderMedical()
    begin
        FnEnterCell(1, 1, 'Pfno', '', true);
        FnEnterCell(1, 2, 'Member Name', '', true);
        FnEnterCell(1, 3, 'D.O.E.(For Staff)', '', true);
        FnEnterCell(1, 4, 'DOB', '', true);
        FnEnterCell(1, 5, 'Age', '', true);
        FnEnterCell(1, 6, 'Ward', '', true);
        FnEnterCell(1, 7, 'Relation(For Dependant)', '', true);
    end;

    local procedure FnCreateHeaderMedicalDependants(RowNo: Integer)
    begin
        FnEnterCell(RowNo, 1, 'Dependant(s)', '', true);
    end;

    local procedure FnCreateLinesMedical(Pfno: Text; MemberName: Text; DOE: Text; DOB: Text; Age: Text; Ward: Text; Relation: Text; RowNo: Integer; IsBold: Boolean; Location: Text)
    begin
        FnEnterCell(RowNo, 1, Pfno, '', IsBold);
        FnEnterCell(RowNo, 2, MemberName, '', IsBold);
        FnEnterCell(RowNo, 3, DOE, '', IsBold);
        FnEnterCell(RowNo, 4, DOB, '', IsBold);
        FnEnterCell(RowNo, 5, Age, '', IsBold);
        FnEnterCell(RowNo, 6, Ward, '', IsBold);
        FnEnterCell(RowNo, 7, Relation, '', IsBold);
        FnEnterCell(RowNo, 8, Location, '', IsBold);
    end;

    procedure FnGetActiveEmployeesCoveredMedically(LocationCode: Code[50])
    var
        Employee: Record Employee;
        EmployeeDepandants: Record "Employee Depandants";
        HRDates: Codeunit "HR Dates";
        RowNo: Integer;
        ColumnNo: Integer;
        ProgressWindow: Dialog;
        CountNo: Integer;
    begin
        FnCreateHeaderMedical();
        Employee.Reset();
       // Employee.SetFilter("Employee Status", '=%1|=%2', Employee."Employee Status"::Active, Employee."Employee Status"::OnLeave);
        //Employee.SetFilter("Type of Employee", '%1|%2', Employee."Type of Employee"::Contract, Employee."Type of Employee"::Seconded);
        Employee.SetRange(Status, Employee.Status::Active);
      //  Employee.SetRange("Covered Medically", Employee."Covered Medically"::Yes);
        if LocationCode <> '' then
            Employee.SetRange("Global Dimension 5 Code", LocationCode);
        Employee.SetFilter("Birth Date", '<>%1', 0D);
        if Employee.FindSet then begin
            RowNo := 1;
            ProgressWindow.Open('Processing for employee : #1######### \ Dependant: #2###########');
            repeat
                RowNo += 1;
                ProgressWindow.Update(1, Employee."Full Name");
                FnCreateLinesMedical(Employee."No." + '-00', Employee."Full Name", Format(Employee."Employment Date"), Format(Employee."Birth Date"),
                                     HRDates.DetermineAge(Employee."Birth Date", Today), Format(Employee."Inpatient Ward Entitlement"), 'STAFF',
                                     RowNo, true, Employee."Global Dimension 5 Code");
                EmployeeDepandants.Reset();
                EmployeeDepandants.SetRange("Employee No.", Employee."No.");
                EmployeeDepandants.SetFilter("Full Name", '<>%1', '');
                EmployeeDepandants.SetFilter("Date of Birth", '<>%1', 0D);
                if EmployeeDepandants.FindFirst() then begin
                    //RowNo+=1;
                    CountNo := 0;
                    //FnCreateHeaderMedicalDependants(RowNo);
                    repeat
                        RowNo += 1;
                        CountNo += 1;
                        ProgressWindow.Update(2, EmployeeDepandants."Full Name");
                        FnCreateLinesMedical(Employee."No." + '-0' + Format(CountNo), EmployeeDepandants."Full Name", '',
                                             Format(EmployeeDepandants."Date of Birth"),
                                             HRDates.DetermineAge(EmployeeDepandants."Date of Birth", Today),
                                             Format(Employee."Inpatient Ward Entitlement"), EmployeeDepandants.Relationship,
                                             RowNo, false, Employee."Global Dimension 5 Code");
                    until EmployeeDepandants.Next = 0;
                end;
            until Employee.Next = 0;
            ProgressWindow.Close;
        end;
    end;
    procedure Createsheet(SheetName: Text; FileName: Text)
    var
        Text001: Label 'GIFI';
    begin
        TempExcelBuffer.CreateNewBook(SheetName);
        TempExcelBuffer.WriteSheet(FileName, CompanyName, UserId);
    end;
    Procedure CloseandOpenExcelFile(SheetName: Text; FileName: Text)
    var
        Text001: Label 'GIFI';
        begin
              TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename((FileName));
        TempExcelBuffer.OpenExcel();
        end;
    procedure FnCreateBookExcelFile(SheetName: Text; FileName: Text)
    var
        Text001: Label 'GIFI';
    begin
        //  TempExcelBuffer.CreateBookAndOpenExcel(FileName, SheetName, Text001, CompanyName, UserId);
        TempExcelBuffer.CreateNewBook(SheetName);
        TempExcelBuffer.WriteSheet(FileName, CompanyName, UserId);
        TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename((FileName));
        TempExcelBuffer.OpenExcel();
    end;

    local procedure "*********Extensions************"()
    begin
    end;

    local procedure FnCreateHeaderExtension()
    begin
        FnEnterCell(1, 1, 'Staff No', '', true);
        FnEnterCell(1, 2, 'Staff Name', '', true);
        FnEnterCell(1, 3, 'Title', '', true);
        FnEnterCell(1, 4, 'Department', '', true);
        FnEnterCell(1, 5, 'Start Date', '', true);
        FnEnterCell(1, 6, 'End Date', '', true);
        FnEnterCell(1, 7, 'Justification', '', true);
    end;

    local procedure FnCreateLinesExtension(EmpNo: Text; EmpName: Text; Title: Text; Department: Text; StartDate: Text; EndDate: Text; Justification: Text; RowNo: Integer; IsBold: Boolean; GrantCode: Text)
    begin
        FnEnterCell(RowNo, 1, EmpNo, '', IsBold);
        FnEnterCell(RowNo, 2, EmpName, '', IsBold);
        FnEnterCell(RowNo, 3, Title, '', IsBold);
        FnEnterCell(RowNo, 4, Department, '', IsBold);
        FnEnterCell(RowNo, 5, StartDate, '', IsBold);
        FnEnterCell(RowNo, 6, EndDate, '', IsBold);
        FnEnterCell(RowNo, 7, Justification, '', IsBold);
        FnEnterCell(RowNo, 8, GrantCode, '', IsBold);
    end;

    procedure FnGetEmployeesWithChanges(EndDate: Date)
    var
        HRDates: Codeunit "HR Dates";
        RowNo: Integer;
        ColumnNo: Integer;
        ProgressWindow: Dialog;
        EmployeeChangeRequest: Record "Employee Change Request";
        ContractChangeLines: Record "Contract Change Lines";
        PortalFactory: Codeunit "Portal Reports";
        StartDate: Date;
        FileManagement: Codeunit "File Management";
        Employee: Record Employee;
        JustificationReason: Text;
        GrantString: Text;
        EmployeeDonorsVar: Record "New Employee Donors";
        Outs: OutStream;
        FileName: Text;
    begin
        FnCreateHeaderExtension();
        StartDate := CalcDate('-CM', EndDate);

        EmployeeChangeRequest.Reset();
        EmployeeChangeRequest.SetRange("Approval Status", EmployeeChangeRequest."Approval Status"::Approved);
        EmployeeChangeRequest.SetFilter("Nature of Change", '=%1|=%2',
                                         EmployeeChangeRequest."Nature of Change"::"New Contract",
                                         EmployeeChangeRequest."Nature of Change"::"Contract Renewal");
        if EmployeeChangeRequest.FindSet then begin
            RowNo := 1;
            repeat
                ContractChangeLines.Reset();
                ContractChangeLines.SetRange("Employee No", EmployeeChangeRequest."Employee No");
                ContractChangeLines.SetRange("Change No", EmployeeChangeRequest."No.");
                ContractChangeLines.SetRange(Status, ContractChangeLines.Status::New);
                if ContractChangeLines.FindFirst() then begin
                    GrantString := '';
                    EmployeeDonorsVar.Reset();
                    EmployeeDonorsVar.SetRange("Contract Code", ContractChangeLines."Contract Code");
                    EmployeeDonorsVar.SetRange("Employee No", ContractChangeLines."Employee No");
                    EmployeeDonorsVar.SetRange("Contract Line No", ContractChangeLines."Line No");
                    //EmployeeDonorsVar.SETRANGE("Grant Status",EmployeeDonorsVar."Grant Status"::Active);
                    if EmployeeDonorsVar.FindSet then begin
                        GrantString := '';
                        repeat
                            GrantString += EmployeeDonorsVar."Donor Code" + ' : ' + Format(EmployeeDonorsVar.Percentage) + '% & ';
                        until EmployeeDonorsVar.Next = 0;
                        if GrantString <> '' then
                            GrantString := DelStr(GrantString, StrLen(GrantString) - 1, 1);
                    end;
                    if EmployeeChangeRequest."Nature of Change" in [EmployeeChangeRequest."Nature of Change"::"New Contract"] then
                        JustificationReason := 'New Employee';
                    if EmployeeChangeRequest."Nature of Change" in [EmployeeChangeRequest."Nature of Change"::"Contract Renewal"] then
                        JustificationReason := 'Contract Extension';
                    if (EmployeeChangeRequest."Last Date Modified" >= CreateDateTime(StartDate, Time)) and (EmployeeChangeRequest."Last Date Modified" <= CreateDateTime(EndDate, Time)) then begin
                        RowNo += 1;
                        FnCreateLinesExtension(ContractChangeLines."Employee No", ContractChangeLines."Employee Name",
                                               ContractChangeLines."Job Title", ContractChangeLines.Department,
                                               Format(ContractChangeLines."Contract Start Date"), Format(ContractChangeLines."Contract End Date"),
                                               JustificationReason,
                                               RowNo, false, GrantString);
                    end;
                end;
            until EmployeeChangeRequest.Next = 0;
        end;
        FileName := StrSubstNo('%1 -  %2Contract Extensions.xlsx', Format(StartDate), Format(Today));
     //   SaveExcelToStream(FileName, Outs);
        // FnCreateExcelFile('Extensions', '\\keklf-hrm52\cogri\My Reports\' + 'Extensions.xlsx');
        IanSendEmailToResponsibleStaff(FileName);
    end;

    procedure SaveExcelToStream(FileName: Text; var Outs: OutStream)
    var
        DocStream: InStream;
        TempBlob: Codeunit "Temp Blob";

    begin
       
    end;

    procedure FnCreateExcelFile(SheetName: Text; FileName: Text)
    var
        Text001: Label 'GIFI';
    begin
        //TempExcelBuffer.CreateBookAndOpenExcel(FileName, SheetName, Text001, CompanyName, UserId);
    end;

    local procedure IanSendEmailToResponsibleStaff(FileName: Text)
    var
        SenderName: Text;
        SenderAddress: Text;
        Recepient: list of [Text];
        Body: Text;
        Subject: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        ReportReceivers: Record "Report Receivers";
        Mail: Codeunit "Email Message";
        Email: Codeunit Email;
        DocStream: InStream;
        TempBlob: Codeunit "Temp Blob";
         Outs: OutStream;
    begin
        ReportReceivers.Reset();
        ReportReceivers.SetRange("Recepient Type", ReportReceivers."Recepient Type"::Receiver);
        if ReportReceivers.FindFirst() then
            Recepient.Add(ReportReceivers."E-mail");
        Subject := 'Contract Extensions';
        Body := 'Hello All! <br><br>Find attached excel sheet of staff who joined and whose contracts have been extended the past month.<br><br>Kind Regards<br>Human Resources Department<br><br><b></i>This is a system generated mail. Please do not reply</i></b>';
        ReportReceivers.Reset();
        ReportReceivers.SetRange("Recepient Type", ReportReceivers."Recepient Type"::Receiver);
        if ReportReceivers.FindSet then begin
            repeat
                Recepient.Add(ReportReceivers."E-mail");
            until ReportReceivers.Next = 0;
        end;
        ReportReceivers.Reset();
        ReportReceivers.SetRange("Recepient Type", ReportReceivers."Recepient Type"::CC);
        if ReportReceivers.FindSet then begin
            repeat
                Recepient.Add(ReportReceivers."E-mail");
            until ReportReceivers.Next = 0;
        end;

        //IanSoftFactory.IanSendEmailWithoutAttachement(Recepient, Subject, Body);
        Mail.Create(Recepient, Subject, Body, true);
         TempExcelBuffer.CreateNewBook(FileName);
        TempExcelBuffer.WriteSheet(FileName, CompanyName, UserId);
        TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename((FileName));
        TempBlob.CreateOutStream(Outs);
        TempExcelBuffer.SaveToStream(Outs, true);
        TempBlob.CreateInStream(DocStream);

        Mail.AddAttachment(FileName, '.xlsx', DocStream);
        Email.Send(Mail);
    end;


}

