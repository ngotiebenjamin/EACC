report 52203566 "Post Payroll"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    ProcessingOnly = true;

    dataset
    {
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
                }
                field("Posting Date"; PostingDate)
                {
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

    trigger OnPreReport()
    begin
        if SelectedPeriod = 0D then
            Error('You must specify the date');

        if PostingDate = 0D then
            Error('You must specify the posting date');

        JournalTemplate := 'GENERAL';
        JournalBatch := 'PAYROLL';
        IanSoftFactory.IanCreateGeneralJournalBatch(JournalTemplate, JournalBatch);
        IanSoftFactory.IanDeleteGeneralJournalLines(JournalTemplate, JournalBatch);


        GeneralLedgerSetup.Get;

        LineNo := 1;

        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Payroll Period", SelectedPeriod);
        PayrollPeriodTransaction.SetRange("Post To Journal", true);
        if PayrollPeriodTransaction.FindFirst() then begin
            repeat
                if PayrollPeriodTransaction.Subledger in [PayrollPeriodTransaction.Subledger::"G/L Account"] then begin
                    LineNo := LineNo + 1;
                    if Employee.Get(PayrollPeriodTransaction."Employee Code") then begin
                        Employee.TestField("Employee Posting Group");
                        if EmployeePostingGroup.Get(Employee."Employee Posting Group") then begin
                            AccountToCredit := PayrollPeriodTransaction."Journal Account Code";
                            DebitAccount := EmployeePostingGroup."Salary Account";
                            if PayrollPeriodTransaction."Transaction Type" in [PayrollPeriodTransaction."Transaction Type"::"Company Deduction"] then
                                if PayrollTransactionCode.Get(PayrollPeriodTransaction."Transaction Code") then
                                    DebitAccount := PayrollTransactionCode."GL Employee Account";
                            IanSoftFactory.FnCreateGnlJournalLineBalanced(JournalTemplate, JournalBatch, Format(SelectedPeriod), LineNo, PayrollPeriodTransaction.Subledger,
                                                                          DebitAccount, PostingDate, 'Payroll Transaction ' + Format(PayrollPeriodTransaction."Transaction Code")
                                                                          + ' ' + Format(PayrollPeriodTransaction."Employee Code") +
                                                                          ' for period ' + Format(SelectedPeriod), GenJournalLine."Account Type"::"G/L Account", AccountToCredit,
                                                                          PayrollPeriodTransaction.Amount, PayrollPeriodTransaction."Global Dimension 1 Code",
                                                                          PayrollPeriodTransaction."Global Dimension 2 Code", '', GenJournalLine."Applies-to Doc. Type"::" ",
                                                                          '', '', 0, '');
                        end;
                    end;
                end;

                if PayrollPeriodTransaction.Subledger in [PayrollPeriodTransaction.Subledger::Employee] then begin
                    if RequestHeader.Get(PayrollPeriodTransaction."Imprest No") then begin
                        LineNo := LineNo + 1;
                        AccountToCredit := PayrollPeriodTransaction."Employee Code";
                        AccountToCredit := PayrollPeriodTransaction."Journal Account Code";
                        IanSoftFactory.FnCreateGnlJournalLineBalanced(JournalTemplate, JournalBatch, Format(SelectedPeriod), LineNo, PayrollPeriodTransaction.Subledger,
                                                                      PayrollPeriodTransaction."Employee Code", PostingDate, 'Payroll Transaction ' + Format(PayrollPeriodTransaction."Transaction Code")
                                                                      + ' ' + Format(PayrollPeriodTransaction."Employee Code") +
                                                                      ' for period ' + Format(SelectedPeriod), RequestHeader."Account Type", RequestHeader."Paying Bank",
                                                                      -PayrollPeriodTransaction.Amount, PayrollPeriodTransaction."Global Dimension 1 Code",
                                                                      PayrollPeriodTransaction."Global Dimension 2 Code", '', GenJournalLine."Applies-to Doc. Type"::" ",
                                                                      PayrollPeriodTransaction."Imprest No", '', 0, '');
                    end;
                end;
            until PayrollPeriodTransaction.Next = 0;
        end;


        PayrollEmployerTransaction.Reset();
        PayrollEmployerTransaction.SetRange("Payroll Period", SelectedPeriod);
        if PayrollPeriodTransaction.FindFirst() then begin
            repeat
                LineNo := LineNo + 1;
                if Employee.Get(PayrollEmployerTransaction."Employee Code") then begin
                    Employee.TestField("Employee Posting Group");
                    if EmployeePostingGroup.Get(Employee."Employee Posting Group") then begin
                        AccountToCredit := PayrollEmployerTransaction."Account To Credit";
                        DebitAccount := PayrollEmployerTransaction."Account To Debit";
                        IanSoftFactory.FnCreateGnlJournalLineBalanced(JournalTemplate, JournalBatch, Format(SelectedPeriod), LineNo, GenJournalLine."Account Type"::"G/L Account",
                                                                      DebitAccount, PostingDate, 'Employer Payroll Transaction ' + Format(PayrollEmployerTransaction."Transaction Code")
                                                                      + ' ' + Format(PayrollEmployerTransaction."Employee Code") +
                                                                      ' for period ' + Format(SelectedPeriod), GenJournalLine."Account Type"::"G/L Account", AccountToCredit,
                                                                      PayrollEmployerTransaction.Amount, Employee."Global Dimension 1 Code",
                                                                      Employee."Global Dimension 2 Code", '', GenJournalLine."Applies-to Doc. Type"::" ",
                                                                      '', '', 0, '');
                    end;
                end;
            until PayrollEmployerTransaction.Next = 0
        end;

        if LineNo > 1 then begin
            Message('%1 Records have been transfered to the journal', LineNo);
        end;

        if LineNo = 0 then
            Message('No records were transfered');



        //IanSoftFactory.IanPostGeneralJournalLines(JournalTemplate,JournalBatch);
    end;

    var
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        GenJournalLine: Record "Gen. Journal Line";
        IanSoftFactory: Codeunit IanSoftFactory;
        PayrollPeriods: Record "Payroll Periods";
        SelectedPeriod: Date;
        JournalTemplate: Code[50];
        JournalBatch: Code[50];
        LineNo: Integer;
        DebitAccount: Code[30];
        PostingDate: Date;
        AccountToCredit: Code[30];
        CurrentBudget: Code[100];
        GeneralLedgerSetup: Record "General Ledger Setup";
        EmployeePostingGroup: Record "Employee Posting Group";
        Employee: Record Employee;
        NoCount: Integer;
        PayrollEmployerTransaction: Record "Payroll Employer Transaction";
        GeneralJournal: Page "General Journal";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        RequestHeader: Record "Request Header";
        CreateCBSPayrollFile: Codeunit "Create CBS Payroll File";
        RowNo: Integer;
        SerialNo: Integer;
        FileType: Text;
        Remarks: Text;
        PayrollNum: Text;
        PayrollCBS: Record "Payroll CBS";
        AmountToTransferToExcel: Decimal;
        InsertRecord: Boolean;

    local procedure IanGetInterestAmount(LoanNo: Code[20]; EmployeeNo: Code[20]; PayrollPeriodVar: Date): Decimal
    var
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
    begin
        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetRange("Employee Code", EmployeeNo);
        PayrollPeriodTransaction.SetRange("Payroll Period", PayrollPeriodVar);
        PayrollPeriodTransaction.SetRange("Loan Number", LoanNo);
        PayrollPeriodTransaction.SetRange("coop parameters", PayrollPeriodTransaction."coop parameters"::"loan Interest");
        if PayrollPeriodTransaction.FindFirst() then
            exit(PayrollPeriodTransaction.Amount)
        else
            exit(0);
    end;
}

