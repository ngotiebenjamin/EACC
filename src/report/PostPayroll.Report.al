report 52203566 "Post Payroll"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    ProcessingOnly = true;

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

    trigger OnPreReport()
    var
    PostPayroll: Codeunit "Post Payroll";
    begin
        if SelectedPeriod = 0D then
            Error('You must specify the date');

        if PostingDate = 0D then
            Error('You must specify the posting date');
            PostPayroll.PostPayroll(SelectedPeriod, PostingDate);
            exit;
        JournalTemplate := 'GENERAL';
        JournalBatch := 'PAYROLL';
        IanSoftFactory.IanCreateGeneralJournalBatch(JournalTemplate, JournalBatch);
        IanSoftFactory.IanDeleteGeneralJournalLines(JournalTemplate, JournalBatch);


        GeneralLedgerSetup.Get;
        //CurrentBudget := GeneralLedgerSetup.CU;
        LineNo := 1;

        PayrollPeriodTransaction.RESET;

        PayrollPeriodTransaction.SETRANGE("Payroll Period", SelectedPeriod);
        PayrollPeriodTransaction.SETFILTER("Group Text", '=%1|=%2|=%3|=%4|=%5', 'ALLOWANCE', 'DEDUCTIONS', 'BASIC SALARY', 'STATUTORIES');
        PayrollPeriodTransaction.SETFILTER("Transaction Code", '<>%1&<>%2&<>%3', 'NPAY', 'TOT-DED', 'CAR BENEFIT');
        PayrollPeriodTransaction.SETFILTER("Transaction Type", '=%1|=%2', PayrollPeriodTransaction."Transaction Type"::Income, PayrollPeriodTransaction."Transaction Type"::Deduction);
        IF PayrollPeriodTransaction.FindSet() THEN BEGIN
            REPEAT
                IF NOT (PayrollPeriodTransaction."coop parameters" IN [PayrollPeriodTransaction."coop parameters"::loan,
                                            PayrollPeriodTransaction."coop parameters"::"loan Interest",
                                            PayrollPeriodTransaction."coop parameters"::shares]) THEN BEGIN
                    IF PayrollPeriodTransaction.Subledger IN [PayrollPeriodTransaction.Subledger::"G/L Account"] THEN BEGIN
                        LineNo := LineNo + 1;
                        IF Employee.GET(PayrollPeriodTransaction."Employee Code") THEN BEGIN
                            GlobalDim1 := Employee."Global Dimension 1 Code";
                            GlobalDim2 := Employee."Global Dimension 2 Code";

                            Employee.TESTFIELD("Employee Posting Group");
                            IF EmployeePostingGroup.GET(Employee."Employee Posting Group") THEN BEGIN
                                IF PayrollPeriodTransaction."Group Text" IN ['ALLOWANCE', 'BASIC SALARY'] THEN BEGIN
                                    DebitAccount := EmployeePostingGroup."Salary Account";
                                    AccountToCredit := EmployeePostingGroup."Net Salary Payable";
                                END;
                                IF PayrollPeriodTransaction."Group Text" IN ['DEDUCTIONS', 'STATUTORIES'] THEN BEGIN
                                    AccountToCredit := PayrollPeriodTransaction."Journal Account Code";
                                    DebitAccount := EmployeePostingGroup."Net Salary Payable";
                                END;
                                IanSoftFactory.FnCreateGnlJournalLineBalanced(JournalTemplate, JournalBatch,FORMAT(SelectedPeriod)
                                , LineNo, PayrollPeriodTransaction.Subledger,
                                                                              DebitAccount, PostingDate, 'Payroll Transaction ' + FORMAT(PayrollPeriodTransaction."Transaction Code")
                                                                              + ' ' + FORMAT(PayrollPeriodTransaction."Employee Code") +
                                                                              ' for period ' + FORMAT(SelectedPeriod), GenJournalLine."Account Type"::"G/L Account", AccountToCredit,
                                                                              PayrollPeriodTransaction.Amount, Employee."Global Dimension 1 Code",
                                                                              Employee."Global Dimension 2 Code", '', GenJournalLine."Applies-to Doc. Type"::" ",
                                                                              '', 0, CurrentBudget);
                            END;
                        END;
                    END;

                    IF PayrollPeriodTransaction.Subledger IN [PayrollPeriodTransaction.Subledger::Employee] THEN BEGIN
                        IF RequestHeader.GET(PayrollPeriodTransaction."Imprest No") THEN BEGIN
                            LineNo := LineNo + 1;
                            AccountToCredit := PayrollPeriodTransaction."Employee Code";
                            AccountToCredit := PayrollPeriodTransaction."Journal Account Code";
                            IanSoftFactory.FnCreateGnlJournalLineBalanced(JournalTemplate, JournalBatch, FORMAT(SelectedPeriod), LineNo, PayrollPeriodTransaction.Subledger,
                                                                          PayrollPeriodTransaction."Employee Code", PostingDate, 'Payroll Transaction ' + FORMAT(PayrollPeriodTransaction."Transaction Code")
                                                                          + ' ' + FORMAT(PayrollPeriodTransaction."Employee Code") +
                                                                          ' for period ' + FORMAT(SelectedPeriod), RequestHeader."Account Type", RequestHeader."Paying Bank",
                                                                          -PayrollPeriodTransaction.Amount, GlobalDim1,
                                                                          GlobalDim2, '', GenJournalLine."Applies-to Doc. Type"::" ",
                                                                          PayrollPeriodTransaction."Imprest No", 0, CurrentBudget);
                        END;
                    END;
                END;
            UNTIL PayrollPeriodTransaction.NEXT = 0;
        END;


        PayrollEmployerTransaction.RESET;
        PayrollEmployerTransaction.SETRANGE("Payroll Period", SelectedPeriod);
        //PayrollEmployerTransaction.SETRANGE("Employee Code",'KCL1244');
        IF PayrollEmployerTransaction.FINDSET() THEN BEGIN
            REPEAT
                LineNo := LineNo + 1;
                IF Employee.GET(PayrollEmployerTransaction."Employee Code") THEN BEGIN
                    Employee.TESTFIELD("Employee Posting Group");
                    IF EmployeePostingGroup.GET(Employee."Employee Posting Group") THEN BEGIN
                        AccountToCredit := PayrollEmployerTransaction."Account To Credit";
                        DebitAccount := EmployeePostingGroup."Salary Account";
                        IanSoftFactory.FnCreateGnlJournalLineBalanced(JournalTemplate, JournalBatch, FORMAT(SelectedPeriod)
                        , LineNo, GenJournalLine."Account Type"::"G/L Account",
                                                                      DebitAccount, PostingDate, 'Employer Payroll Transaction ' + FORMAT(PayrollEmployerTransaction."Transaction Code")
                                                                      + ' ' + FORMAT(PayrollEmployerTransaction."Employee Code") +
                                                                      ' for period ' + FORMAT(SelectedPeriod), GenJournalLine."Account Type"::"G/L Account", AccountToCredit,
                                                                      PayrollEmployerTransaction.Amount, Employee."Global Dimension 1 Code",
                                                                      Employee."Global Dimension 2 Code", '', GenJournalLine."Applies-to Doc. Type"::" ",
                                                                      '', 0, CurrentBudget);
                    END;
                END;
            UNTIL PayrollEmployerTransaction.NEXT = 0
        END;

        IF LineNo > 1 THEN BEGIN
            MESSAGE('%1 Records have been transfered to the journal', LineNo);
        END;

        IF LineNo = 0 THEN
            MESSAGE('No records were transfered');



        //IanSoftFactory.IanPostGeneralJournalLines(JournalTemplate,JournalBatch);

        //     RowNo := 1;
        //     SerialNo := 0;
        //     PayrollPeriodTransaction.RESET;
        //     PayrollPeriodTransaction.SETRANGE("Payroll Period", SelectedPeriod);
        //     PayrollPeriodTransaction.SETFILTER("coop parameters", '=%1|=%2|=%3',
        //                                       PayrollPeriodTransaction."coop parameters"::loan,
        //                                       PayrollPeriodTransaction."coop parameters"::"loan Interest",
        //                                       PayrollPeriodTransaction."coop parameters"::shares);
        //     IF PayrollPeriodTransaction.FINDSET THEN BEGIN
        //         IanSoftFactory.FnMakeExcelHeader();
        //         REPEAT
        //             InsertRecord := TRUE;
        //             AmountToTransferToExcel := 0;
        //             RowNo := RowNo + 1;
        //             SerialNo := SerialNo + 1;
        //             IF PayrollPeriodTransaction."Transaction Code" IN ['0024'] THEN BEGIN
        //                 FileType := 'UBF';
        //                 Remarks := 'wCont';
        //                 AmountToTransferToExcel := PayrollPeriodTransaction.Amount;
        //             END;
        //             IF PayrollPeriodTransaction."coop parameters" IN [PayrollPeriodTransaction."coop parameters"::loan] THEN BEGIN
        //                 FileType := 'LOANS';
        //                 Remarks := 'sLoan';
        //                 IF PayrollTransactionCode.GET(PayrollPeriodTransaction."Transaction Code") THEN
        //                     IF PayrollTransactionCode."Repayment Method" IN [PayrollTransactionCode."Repayment Method"::Amortized] THEN
        //                         AmountToTransferToExcel := PayrollPeriodTransaction.Amount + IanGetInterestAmount(PayrollPeriodTransaction."Loan Number",
        //                                                                                                       PayrollPeriodTransaction."Employee Code",
        //                                                                                                       PayrollPeriodTransaction."Payroll Period", PayrollPeriodTransaction."Transaction Code")
        //                     ELSE
        //                         AmountToTransferToExcel := PayrollPeriodTransaction.Amount;
        //             END;
        //             IF PayrollPeriodTransaction."coop parameters" IN [PayrollPeriodTransaction."coop parameters"::"loan Interest"] THEN BEGIN
        //                 FileType := 'LOANS';
        //                 Remarks := 'sInterest';
        //                 IF PayrollTransactionCode.GET(PayrollPeriodTransaction."Transaction Code") THEN
        //                     IF NOT (PayrollTransactionCode."Repayment Method" IN [PayrollTransactionCode."Repayment Method"::Amortized]) THEN
        //                         AmountToTransferToExcel := PayrollPeriodTransaction.Amount
        //                     ELSE BEGIN
        //                         InsertRecord := FALSE;
        //                         RowNo := RowNo - 1;
        //                         SerialNo := SerialNo - 1;
        //                     END;
        //             END;
        //             IF (PayrollPeriodTransaction."coop parameters" IN [PayrollPeriodTransaction."coop parameters"::shares]) and
        //               not (PayrollPeriodTransaction."Transaction Code" IN ['0024']) THEN BEGIN
        //                 FileType := 'BOSA';
        //                 Remarks := 'sShare';
        //                 AmountToTransferToExcel := PayrollPeriodTransaction.Amount;
        //             END;
        //             IF InsertRecord THEN
        //                 IanSoftFactory.FnCreateExcelLines(FileType, FORMAT(SerialNo), PayrollPeriodTransaction."Employee Code",
        //                                                        AmountToTransferToExcel,
        //                                                        PayrollPeriodTransaction."Loan Number",
        //                                                        Remarks, RowNo);
        //         UNTIL PayrollPeriodTransaction.NEXT = 0;
        //     END;
        //     IanSoftFactory.FnOpenExcelFile(FORMAT(SelectedPeriod, 0, '<Month Text>/<Year4>'), 'Payroll Data For ' + FORMAT(SelectedPeriod));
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
        CurrentBudget: Code[100];
        GeneralLedgerSetup: Record "General Ledger Setup";
        EmployeePostingGroup: Record "Employee Posting Group";
        Employee: Record Employee;
        NoCount: Integer;
        PayrollEmployerTransaction: Record "Payroll Employer Transaction";
        GeneralJournal: Page "General Journal";
        PayrollTransactionCode: Record "Payroll Transaction Code";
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
}

