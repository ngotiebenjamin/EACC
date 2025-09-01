codeunit 52203478 "Portal Reports"
{

    trigger OnRun()
    begin
        //  Message(IanGeneratePayslip('50417', DMY2Date(01, 01, 2024)));
        GeneratearningsDeductionReport(07, 2025);
    end;

    var
        Text0001: Label '';
        SearchDirectory: Text[250];

    //[Scope('Personalization')]
    procedure IanGenerateImprest(Imprest: Code[20]): Text
    var
        ImprestPrintOut: Report "Imprest Print Out";
        RequestHeader: Record "Request Header";
        FilePath: Text;
        FileName: Text;
        RequestLines: Record "Request Lines";
    begin
        RequestLines.Reset();
        RequestLines.SetRange("Request No", Imprest);
        if RequestLines.FindFirst() then begin
            RequestHeader.Reset();
            if RequestHeader.Get(Imprest) then begin
                FileName := IanCreatePath + Imprest + '' + 'Imprest' + '.pdf';
                Clear(ImprestPrintOut);
                ImprestPrintOut.SetTableView(RequestLines);
                ImprestPrintOut.Header(RequestHeader);
                // if ImprestPrintOut.SaveAsPdf(FileName) then
                //     exit(FileName);
            end;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanGenerateImprestSurrender(Surrender: Code[20]): Text
    var
        ImprestSurrenderPrintOut: Report "Imprest Surrender Print Out";
        RequestHeader: Record "Request Header";
        FilePath: Text;
        FileName: Text;
        RequestLines: Record "Request Lines";
    begin
        RequestLines.Reset();
        RequestLines.SetRange("Request No", Surrender);
        if RequestLines.FindFirst() then begin
            RequestHeader.Reset();
            if RequestHeader.Get(Surrender) then begin
                FileName := IanCreatePath + Surrender + '' + 'Surrender' + '.pdf';
                Clear(ImprestSurrenderPrintOut);
                ImprestSurrenderPrintOut.SetTableView(RequestLines);
                ImprestSurrenderPrintOut.Header(RequestHeader);
                // if ImprestSurrenderPrintOut.SaveAsPdf(FileName) then
                //     exit(FileName);
            end;
        end;
    end;


    procedure IanCreatePath(): Text[250]
    var
        FileManagement: Codeunit "File Management";
    begin
        SearchDirectory := Text0001;
        // if not FileManagement.ServerDirectoryExists(SearchDirectory) then
        //     FileManagement.ServerCreateDirectory(SearchDirectory);

        exit(Format(SearchDirectory));
    end;

    //[Scope('Personalization')]
    procedure IanGenerateLeaveStatement(EmpNo: Code[20]): Text
    var
        LeaveStatement: Report "Leave Statement";
        Employee: Record Employee;
        FilePath: Text;
        FileName: Text;
        CreatedDir: Text;
    begin
        CreatedDir := IanCreatePath;
        Employee.Reset();
        Employee.Reset();
        Employee.SetRange("No.", EmpNo);
        if Employee.FindSet() then begin
            RecRef.GetTable(Employee);
            TempBlob.CreateOutStream(outStreamReport);
            TempBlob.CreateInStream(inStreamReport);
            Report.SaveAs(Report::"Leave Statement", '', ReportFormat::Pdf, outStreamReport, RecRef);
            exit(Base64Convert.ToBase64(inStreamReport));
        end;
    end;

    //[Scope('Personalization')]
    procedure IanGenerateMedicalStatement(EmpNo: Code[20]): Text
    var
        LeaveStatement: Report "Medical Cover statement";
        Employee: Record Employee;
        FilePath: Text;
        FileName: Text;
        CreatedDir: Text;
        MedicalLedgerEntries: Record "Medical Ledger Entries";
    begin
        CreatedDir := IanCreatePath;
        MedicalLedgerEntries.Reset();
        MedicalLedgerEntries.SetRange("Employee No.", EmpNo);
        if MedicalLedgerEntries.Find('-') then begin
            FileName := IanCreatePath + EmpNo + '' + 'MedicalStatement' + '.pdf';
            Clear(LeaveStatement);
            LeaveStatement.SetTableView(MedicalLedgerEntries);
            // if LeaveStatement.SaveAsPdf(FileName) then
            //     exit(FileName);
        end;
    end;

    //[Scope('Personalization')]
    procedure IanGeneratep9(EmpNo: Code[20]; SelectedYear: Integer): Text
    var
        P9: Report "P9 Portal";
        Employee: Record Employee;
        FilePath: Text;
        FileName: Text;
        CreatedDir: Text;
        PayrollEmployeeP9TaxInfo: Record "Payroll Employee P9 Tax Info";
    begin
        CreatedDir := IanCreatePath;
        PayrollEmployeeP9TaxInfo.Reset();
        PayrollEmployeeP9TaxInfo.SetRange("Employee Code", EmpNo);
        if PayrollEmployeeP9TaxInfo.FindSet then begin
            FileName := IanCreatePath + EmpNo + '' + 'p9' + '.pdf';
            Clear(P9);
            P9.SetTableView(PayrollEmployeeP9TaxInfo);
            P9.InitPeriod(SelectedYear);
            RecRef.GetTable(PayrollEmployeeP9TaxInfo);
            TempBlob.CreateOutStream(outStreamReport);
            P9.SaveAs('', ReportFormat::Pdf, outStreamReport, RecRef);
            TempBlob.CreateInStream(inStreamReport);
            exit(Base64Convert.ToBase64(inStreamReport));
        end else
            Error('no data found');
    end;

    //[Scope('Personalization')]
    procedure IanGeneratePayslip(EmpNo: Code[20]; SelectedPeriod: Date): Text
    var
        Payslip: Report "Employee Payslip portal";
        Employee: Record Employee;
        FilePath: Text;
        FileName: Text;
        CreatedDir: Text;
        Base64: Text;
        SalaryCard: Record "Payroll Salary Card";
        Mail: Codeunit "Email Message";
        Email: Codeunit Email;
    begin
        CreatedDir := IanCreatePath;
        Employee.Get(EmpNo);
        SalaryCard.Reset();
        SalaryCard.SetRange("Employee Code", EmpNo);
        SalaryCard.SetRange("Period Filter", SelectedPeriod);
        Clear(Payslip);
        Payslip.SetTableView(Employee);
        Payslip.InitPeriod(SelectedPeriod, EmpNo);
        RecRef.GetTable(SalaryCard);
        TempBlob.CreateOutStream(outStreamReport);
        Payslip.SaveAs('', ReportFormat::Pdf, outStreamReport, RecRef);
        //Report.SaveAs(Report::"Employee Payslip Portal", '', ReportFormat::Pdf, outStreamReport,RecRef);
        TempBlob.CreateInStream(inStreamReport);
        Base64 := Base64Convert.ToBase64(inStreamReport);
        exit(Base64);
        // end;
    end;

    procedure GeneratePayslip(EmpNo: Code[20]; SelectedPeriod: Date): Text
    var
        Payslip: Report "New Payslip Portal";
        Employee: Record Employee;
        FilePath: Text;
        FileName: Text;
        CreatedDir: Text;
        Base64: Text;
        SalaryCard: Record Employee;
        Mail: Codeunit "Email Message";
        Email: Codeunit Email;
    begin
        CreatedDir := IanCreatePath;
        Employee.Get(EmpNo);
        SalaryCard.Reset();
        SalaryCard.SetRange("No.", EmpNo);
        SalaryCard.SetRange("Pay Period Filter", SelectedPeriod);
        Clear(Payslip);
        Payslip.SetTableView(Employee);
        Payslip.InitPeriod(SelectedPeriod, EmpNo);
        RecRef.GetTable(SalaryCard);
        TempBlob.CreateOutStream(outStreamReport);
        Payslip.SaveAs('', ReportFormat::Pdf, outStreamReport, RecRef);
        //Report.SaveAs(Report::"Employee Payslip Portal", '', ReportFormat::Pdf, outStreamReport,RecRef);
        TempBlob.CreateInStream(inStreamReport);
        Base64 := Base64Convert.ToBase64(inStreamReport);
        exit(Base64);
        // end;
    end;
    //  procedure GeneratePayslip(EmpNo: Code[20]; SelectedPeriod: Date): Text
    // var
    //     Payslip: Report "Employee Payslip Portal 2";
    //     Employee: Record Employee;
    //     FilePath: Text;
    //     FileName: Text;
    //     CreatedDir: Text;
    //     Base64: Text;
    //     SalaryCard: Record "Payroll Salary Card";
    //     Mail: Codeunit "Email Message";
    //     Email: Codeunit Email;
    // begin
    //     CreatedDir := IanCreatePath;
    //     Employee.Get(EmpNo);
    //     SalaryCard.Reset();
    //     SalaryCard.SetRange("Employee Code", EmpNo);
    //     SalaryCard.SetRange("Period Filter", SelectedPeriod);
    //     Clear(Payslip);
    //     Payslip.SetTableView(Employee);
    //     Payslip.InitPeriod(SelectedPeriod, EmpNo);
    //     RecRef.GetTable(SalaryCard);
    //     TempBlob.CreateOutStream(outStreamReport);
    //     Payslip.SaveAs('', ReportFormat::Pdf, outStreamReport,RecRef);
    //     //Report.SaveAs(Report::"Employee Payslip Portal", '', ReportFormat::Pdf, outStreamReport,RecRef);
    //     TempBlob.CreateInStream(inStreamReport);
    //     Base64 := Base64Convert.ToBase64(inStreamReport);
    //     exit(Base64);
    //     // end;
    // end;


    //[Scope('Personalization')]
    procedure IanGenerateNewEmployeeAppraisalReport(EmployeeNo: Code[20]; AppraisalNo: Code[20]): Text
    var
        AppraisalReport: Report "Appraisal Report New Employee";
        AppraisalHeader: Record "Appraisal Header";
        FilePath: Text;
        FileName: Text;
        CreatedDir: Text;
        AppraisalReportShortTerm: Report "Appraisal Report Short Term";
        AnnualAppraisalSummary: Report "Appraisal Summary";
    begin
        CreatedDir := IanCreatePath;
        if AppraisalNo <> '' then begin
            AppraisalHeader.Reset();
            AppraisalHeader.SetRange("Appraisal No", AppraisalNo);
            AppraisalHeader.SetRange("Employee No", EmployeeNo);
            if AppraisalHeader.FindFirst() then begin
                if AppraisalHeader."New Employee" then begin
                    FileName := IanCreatePath + EmployeeNo + '' + 'NewEmpAppReport' + '.pdf';
                    Clear(AppraisalReport);
                    AppraisalReport.SetTableView(AppraisalHeader);
                    RecRef.GetTable(AppraisalHeader);
                    TempBlob.CreateOutStream(outStreamReport);
                    TempBlob.CreateInStream(inStreamReport);
                    Report.SaveAs(Report::"Appraisal Report New Employee", '', ReportFormat::Pdf, outStreamReport, RecRef);
                    exit(Base64Convert.ToBase64(inStreamReport));
                end;
                if AppraisalHeader."Is Short Term" then begin
                    FileName := IanCreatePath + EmployeeNo + '' + 'ShortTermAppReport' + '.pdf';
                    Clear(AppraisalReportShortTerm);
                    AppraisalReportShortTerm.SetTableView(AppraisalHeader);
                    RecRef.GetTable(AppraisalHeader);
                    TempBlob.CreateOutStream(outStreamReport);
                    TempBlob.CreateInStream(inStreamReport);
                    Report.SaveAs(Report::"Appraisal Report Short Term", '', ReportFormat::Pdf, outStreamReport, RecRef);
                    exit(Base64Convert.ToBase64(inStreamReport));
                end;
                if AppraisalHeader."Is Long Term" then begin
                    FileName := IanCreatePath + EmployeeNo + '' + 'ShortTermAppReport' + '.pdf';
                    Clear(AnnualAppraisalSummary);
                    AnnualAppraisalSummary.SetTableView(AppraisalHeader);
                    RecRef.GetTable(AppraisalHeader);
                    TempBlob.CreateOutStream(outStreamReport);
                    TempBlob.CreateInStream(inStreamReport);
                    Report.SaveAs(Report::"Appraisal Summary", '', ReportFormat::Pdf, outStreamReport, RecRef);
                    exit(Base64Convert.ToBase64(inStreamReport));
                end;
            end;
        end else begin
            AppraisalHeader.Reset();
            AppraisalHeader.SetRange("Employee No", EmployeeNo);
            AppraisalHeader.SetCurrentKey("Appraisal No");
            AppraisalHeader.SetAscending("Appraisal No", true);
            if AppraisalHeader.FindLast then begin
                if AppraisalHeader."New Employee" then begin
                    FileName := IanCreatePath + EmployeeNo + '' + 'NewEmpAppReport' + '.pdf';
                    Clear(AppraisalReport);
                    AppraisalReport.SetTableView(AppraisalHeader);
                    RecRef.GetTable(AppraisalHeader);
                    TempBlob.CreateOutStream(outStreamReport);
                    TempBlob.CreateInStream(inStreamReport);
                    Report.SaveAs(Report::"Appraisal Report New Employee", '', ReportFormat::Pdf, outStreamReport, RecRef);
                    exit(Base64Convert.ToBase64(inStreamReport));
                end;
                if AppraisalHeader."Is Short Term" then begin
                    FileName := IanCreatePath + EmployeeNo + '' + 'ShortTermAppReport' + '.pdf';
                    Clear(AppraisalReportShortTerm);
                    AppraisalReportShortTerm.SetTableView(AppraisalHeader);
                    RecRef.GetTable(AppraisalHeader);
                    TempBlob.CreateOutStream(outStreamReport);
                    TempBlob.CreateInStream(inStreamReport);
                    Report.SaveAs(Report::"Appraisal Report Short Term", '', ReportFormat::Pdf, outStreamReport, RecRef);
                    exit(Base64Convert.ToBase64(inStreamReport));
                end;
                if AppraisalHeader."Is Long Term" then begin
                    FileName := IanCreatePath + EmployeeNo + '' + 'ShortTermAppReport' + '.pdf';
                    Clear(AnnualAppraisalSummary);
                    AnnualAppraisalSummary.SetTableView(AppraisalHeader);
                    RecRef.GetTable(AppraisalHeader);
                    TempBlob.CreateOutStream(outStreamReport);
                    TempBlob.CreateInStream(inStreamReport);
                    Report.SaveAs(Report::"Appraisal Summary", '', ReportFormat::Pdf, outStreamReport, RecRef);
                    exit(Base64Convert.ToBase64(inStreamReport));
                end;
            end;
        end;
    end;

    procedure GeneratearningsDeductionReport(PeriodMonth: Integer; PeriodYear: Integer) Base64: Text
    var
        EarningsDeductions: Report EarningsDeductions;
        TempBlob: Codeunit "Temp Blob";
        RecRef: RecordRef;
        outStreamReport: OutStream;
        inStreamReport: InStream;
        PayrollPeriod: Date;
        Emp: Record Employee;
    begin
        PayrollPeriod := DMY2Date(01, PeriodMonth, PeriodYear);
        EarningsDeductions.InitPeriod(PayrollPeriod);
        EarningsDeductions.SetTableView(Emp);
        RecRef.GetTable(Emp);
        TempBlob.CreateOutStream(outStreamReport);
        EarningsDeductions.SaveAs('', ReportFormat::Pdf, outStreamReport, RecRef);
        TempBlob.CreateInStream(inStreamReport);
        Base64 := Base64Convert.ToBase64(inStreamReport);
        exit(Base64);
    end;

    procedure GetPayrollVarianceReport(PeriodMonth: Integer; PeriodYear: Integer): Text
    var
        DetailedVariance: Report "Detailed Variance";
        TempBlob: Codeunit "Temp Blob";
        RecRef: RecordRef;
        outStreamReport: OutStream;
        inStreamReport: InStream;
        PayrollPeriod: Date;
        Emp: Record Employee;
        Base64: Text;
    begin
        PayrollPeriod := DMY2Date(01, PeriodMonth, PeriodYear);
        DetailedVariance.InitPeriod(PayrollPeriod);
        TempBlob.CreateOutStream(outStreamReport);
        DetailedVariance.SaveAs('', ReportFormat::Pdf, outStreamReport);
        TempBlob.CreateInStream(inStreamReport);
        Base64 := Base64Convert.ToBase64(inStreamReport);
        exit(Base64);
    end;

    procedure GetPerItemListingReport(PeriodMonth: Integer; PeriodYear: Integer): Text
    var
        PerItemListing: Report "Per Item Listing";
        TempBlob: Codeunit "Temp Blob";
        RecRef: RecordRef;
        outStreamReport: OutStream;
        inStreamReport: InStream;
        PayrollPeriod: Date;
        Base64: Text;
    begin
        // PayrollPeriod := DMY2Date(01, PeriodMonth, PeriodYear);
        // PerItemListing.InitPeriod(PayrollPeriod);
        // PerItemListing.SetTableView(Emp);
        // RecRef.GetTable(Emp);
        // TempBlob.CreateOutStream(outStreamReport);
        // PerItemListing.SaveAs('', ReportFormat::Pdf, outStreamReport, RecRef);
        // TempBlob.CreateInStream(inStreamReport);
        // Base64 := Base64Convert.ToBase64(inStreamReport);
        // exit(Base64);

        PayrollPeriod := DMY2Date(01, PeriodMonth, PeriodYear);
        PerItemListing.InitPeriod(PayrollPeriod);
        TempBlob.CreateOutStream(outStreamReport);
        PerItemListing.SaveAs('', ReportFormat::Pdf, outStreamReport);
        TempBlob.CreateInStream(inStreamReport);
        Base64 := Base64Convert.ToBase64(inStreamReport);
        exit(Base64);
    end;

    Procedure GetNetPayReport(PeriodMonth: Integer; PeriodYear: Integer): Text
    var
        NetPayReport: Report "Net Pay";
        TempBlob: Codeunit "Temp Blob";
        RecRef: RecordRef;
        outStreamReport: OutStream;
        inStreamReport: InStream;
        PayrollPeriod: Date;
        Emp: Record Employee;
        Base64: Text;
    begin
        PayrollPeriod := DMY2Date(01, PeriodMonth, PeriodYear);
        NetPayReport.InitPeriod(PayrollPeriod);
        NetPayReport.SetTableView(Emp);
        TempBlob.CreateOutStream(outStreamReport);
        NetPayReport.SaveAs('', ReportFormat::Pdf, outStreamReport);
        TempBlob.CreateInStream(inStreamReport);
        Base64 := Base64Convert.ToBase64(inStreamReport);
        exit(Base64);
    end;

    procedure IanCreatePathWithVariable(FilePath: Text): Text[250]
    var
        FileManagement: Codeunit "File Management";
    begin

        // if not FileManagement.ServerDirectoryExists(FilePath) then
        //     FileManagement.ServerCreateDirectory(FilePath);

        exit(Format(FilePath));
    end;

    var
        RecRef: RecordRef;
        outStreamReport: OutStream;
        inStreamReport: InStream;
        TempBlob: Codeunit "Temp Blob";
        Base64Convert: Codeunit "Base64 Convert";
}

