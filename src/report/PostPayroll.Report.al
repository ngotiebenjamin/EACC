report 52203566 "Post Payroll"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    ProcessingOnly = true;
    dataset
    {
        dataitem(Emp; Employee)
        {
            RequestFilterFields = "Type of Employee";

            trigger OnPreDataItem()
            var
                PayrollVitalSetup: Record "Payroll Vital Setup";
                GenJnlLine: Record "Gen. Journal Line";
                ConfirmManagement: Codeunit "Confirm Management";
                GenJnlTemplate: Record "Gen. Journal Template";
                PayrollDetails: Record "Payroll Details";
            begin

                PayrollPeriod := SelectedPeriod;
                EmpType := Emp.GetFilter("Type of Employee");
                PayrollVitalSetup.Get();
                Typeofemployee := Emp."Type of Employee";
                IDENTIFIER := Format(Date2DMY(PayrollPeriod, 3)) + '-' + Format(Date2DMY(PayrollPeriod, 2));
                PayrollDetails.RESET();
                PayrollDetails.SETRANGE(IDENTIFIER, IDENTIFIER);
                if not PayrollDetails.IsEmpty() then
                    PayrollDetails.DeleteAll();
                PostPayroll.InitPayrollHeader(IDENTIFIER, PayrollPeriod);
                Dim1 := PayrollVitalSetup."Payroll Dimension 1 Code";
                Dim2 := PayrollVitalSetup."Payroll Dimension 2 Code";
                PayrollVitalSetup.TestField("Payroll Journal");
                PayrollVitalSetup.TestField("Payroll Journal Batch");
                JournalBatch := PayrollVitalSetup."Payroll Journal Batch";
                JournalTemplate := PayrollVitalSetup."Payroll Journal";
                IanSoftFactory.IanDeleteGeneralJournalLines(JournalTemplate, JournalBatch);
                DocNo := FORMAT(PayrollPeriod);
               // PostPayroll.PostBasicSalary(EmpType, PayrollPeriod, JournalTemplate, JournalBatch, PostingDate, Dim1, Dim2, LineNo, IDENTIFIER);
                PostPayroll.PostEarnings(EmpType, PayrollPeriod, JournalTemplate, JournalBatch, PostingDate, Dim1, Dim2, LineNo, IDENTIFIER);
                PostPayroll.PostDeductions(EmpType, PayrollPeriod, JournalTemplate, JournalBatch, PostingDate, Dim1, Dim2, LineNo, IDENTIFIER);
                PostPayroll.PostNetPay(EmpType, PayrollPeriod, JournalTemplate, JournalBatch, PostingDate, Dim1, Dim2, LineNo, IDENTIFIER);
                PostPayroll.SendToSage(IDENTIFIER, PayrollPeriod, JournalTemplate, JournalBatch, PostingDate, Dim1, Dim2);


                GenJnlLine.RESET();
                GenJnlLine.SETRANGE("Journal Template Name", JournalTemplate);
                GenJnlLine.SETRANGE("Journal Batch Name", JournalBatch);
                if GenJnlLine.FindSet() then begin
                    if ConfirmManagement.GetResponseOrDefault('Payroll journal for the period ' + format(PayrollPeriod, 0, '<month text> <year4>') + ' has been created. Do you want to open it?', true) then begin
                        GenJnlTemplate.RESET();
                        GenJnlTemplate.SETRANGE(Name, JournalTemplate);
                        GenJnlTemplate.FindFirst();
                        PostPayroll.RunTemplateJournalPage(GenJnlTemplate, GenJnlLine);
                    end;
                end;

            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field(" Payroll Period"; SelectedPeriod)
                {
                    TableRelation = "Payroll Periods"."Start Date";
                    ApplicationArea = All;
                }
                field("Posting Date"; PostingDate)
                {
                    ApplicationArea = all;
                }
                
               
            }
        }

        actions
        {
        }
    }

    labels
    {
    }
    trigger OnPostReport()
    begin

    end;

    trigger OnPreReport()
    var
    PostPayroll: Codeunit "Post Payroll";
    begin
        if SelectedPeriod = 0D then
            Error('You must specify the date');

        if PostingDate = 0D then
            Error('You must specify the posting date');

        JournalTemplate := 'GENERAL';
        JournalBatch := 'PAYROLL';
        IanSoftFactory.IanCreateGeneralJournalBatch(JournalTemplate, JournalBatch);

    end;

    trigger OnInitReport()
    var
        PayrollPeriods: Record "Payroll Periods";
        EndMonth: Date;
    begin
        PayrollPeriods.RESET;
        PayrollPeriods.SETRANGE(Closed,false);
        if PayrollPeriods.FINDFIRST() then begin
            SelectedPeriod := PayrollPeriods."Start Date";
            EndMonth := CalcDate('CM', SelectedPeriod);
            PostingDate := EndMonth;
        end else begin
            SelectedPeriod := 0D;
        end;
    end;


    LOCAL PROCEDURE IanGetInterestAmount(LoanNo: Code[20]; EmployeeNo: Code[20]; PayrollPeriodVar: Date; LoanTransCode: code[20]): Decimal;
    VAR
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
    BEGIN
        PayrollPeriodTransaction.RESET;
        PayrollPeriodTransaction.SETRANGE("Employee Code", EmployeeNo);
        PayrollPeriodTransaction.SETRANGE("Payroll Period", PayrollPeriodVar);
        PayrollPeriodTransaction.SETRANGE("Transaction code", LoanTransCode + '-INT');
        PayrollPeriodTransaction.SETRANGE("coop parameters", PayrollPeriodTransaction."coop parameters"::"loan Interest");
        IF PayrollPeriodTransaction.FINDFIRST THEN
            EXIT(PayrollPeriodTransaction.Amount)
        ELSE
            EXIT(0);
    END;

    var
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        GenJournalLine: Record "Gen. Journal Line";
        IanSoftFactory: Codeunit IanSoftFactory;
        PayrollPeriods: Record "Payroll Periods";

        RequestHeader: Record "Request Header";
        SelectedPeriod: Date;
        JournalTemplate: Code[50];
        JournalBatch: Code[50];
        LineNo: Integer;
        DebitAccount: Code[30];
        PostingDate: Date;
        AccountToCredit: Code[30];
        PostPayroll: Codeunit "Post Payroll";
        CurrentBudget: Code[100];
        EmpType:Text;
        GeneralLedgerSetup: Record "General Ledger Setup";
        EmployeePostingGroup: Record "Employee Posting Group";
        Employee: Record Employee;
        NoCount: Integer;
        PayrollEmployerTransaction: Record "Payroll Employer Transaction";
        GeneralJournal: Page "General Journal";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        Typeofemployee: Option Permanent,Contract,Secondment,Seconded,Intern,Casual,"Short Term",Board;
        RowNo: Integer;
        SerialNo: Integer;
        FileType: Text;
        Remarks: Text;
        PayrollNum: Text;
        AmountToTransferToExcel: Decimal;
        InsertRecord: Boolean;
        GlobalDim1: Code[20];
        GlobalDim2: Code[20];
        RowNoNetPay: Integer;
        ExcelBuffer: Record 370;
        EmployeePostingGroup1: Record "Employee Posting Group";
        Dim1: Code[20];
        Dim2: Code[20];
        IDENTIFIER: Code[20];
        PayrollPeriod: Date;
        DocNo: Text[20];

}

