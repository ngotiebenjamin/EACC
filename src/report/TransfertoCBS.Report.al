report 52203591 "Transfer to CBS"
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


        LineNo := 0;

        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetFilter("coop parameters", '=%1|=%2|=%3', PayrollPeriodTransaction."coop parameters"::loan,
                                            PayrollPeriodTransaction."coop parameters"::"loan Interest",
                                            PayrollPeriodTransaction."coop parameters"::shares);
        PayrollPeriodTransaction.SetRange("Payroll Period", SelectedPeriod);
        if PayrollPeriodTransaction.FindSet then begin
            repeat
                PayrollCBS.Init;
                PayrollCBS."Entry No" := PayrollCBS.Count + 1;
                PayrollCBS."Employee No" := PayrollPeriodTransaction."Employee Code";
                PayrollCBS."Employee Name" := PayrollPeriodTransaction."Staff Name";
                PayrollCBS."Loan No" := PayrollPeriodTransaction."Loan Number";
                PayrollCBS."Bosa Number" := PayrollPeriodTransaction.Membership;
                PayrollCBS."Global Dimension 1 Code" := PayrollPeriodTransaction."Global Dimension 1 Code";
                PayrollCBS."Global Dimesnion 2 Code" := PayrollPeriodTransaction."Global Dimension 2 Code";
                PayrollCBS.Amount := PayrollPeriodTransaction.Amount;
                PayrollCBS."Gl Account" := PayrollPeriodTransaction."Journal Account Code";
                Employee.Get(PayrollPeriodTransaction."Employee Code");
                Employee.TestField("Passport Number");
                PayrollCBS."Fosa Account" := Employee."Passport Number";
                PayrollCBS."Bosa Number" := Employee."County of Origin";
                PayrollCBS."Employee Name" := Employee."Full Name";
                PayrollCBS."Transaction Code" := PayrollPeriodTransaction."Transaction Code";
                PayrollCBS."Payroll Period" := PayrollPeriodTransaction."Payroll Period";
                if PayrollPeriodTransaction."coop parameters" in [PayrollPeriodTransaction."coop parameters"::loan] then
                    PayrollCBS."Transaction Type" := PayrollCBS."Transaction Type"::Loan;
                if PayrollPeriodTransaction."coop parameters" in [PayrollPeriodTransaction."coop parameters"::"loan Interest"] then
                    PayrollCBS."Transaction Type" := PayrollCBS."Transaction Type"::"Loan Interest";
                if PayrollPeriodTransaction."coop parameters" in [PayrollPeriodTransaction."coop parameters"::shares] then
                    PayrollCBS."Transaction Type" := PayrollCBS."Transaction Type"::Deposit;
                if not PayrollCBS.Get(PayrollPeriodTransaction."Employee Code", PayrollPeriodTransaction."Transaction Code", PayrollPeriodTransaction."Payroll Period") then begin
                    LineNo := LineNo + 1;
                    PayrollCBS.Insert;
                end;
            until PayrollPeriodTransaction.Next = 0;
        end;

        PayrollPeriodTransaction.Reset();
        PayrollPeriodTransaction.SetFilter("Transaction Code", 'NPAY');
        PayrollPeriodTransaction.SetRange("Payroll Period", SelectedPeriod);
        if PayrollPeriodTransaction.FindSet then begin
            repeat
                PayrollCBS.Init;
                PayrollCBS."Entry No" := PayrollCBS.Count + 1;
                PayrollCBS."Employee No" := PayrollPeriodTransaction."Employee Code";
                PayrollCBS."Employee Name" := PayrollPeriodTransaction."Staff Name";
                PayrollCBS."Loan No" := PayrollPeriodTransaction."Loan Number";
                PayrollCBS."Fosa Account" := PayrollPeriodTransaction.Membership;
                PayrollCBS."Global Dimension 1 Code" := PayrollPeriodTransaction."Global Dimension 1 Code";
                PayrollCBS."Global Dimesnion 2 Code" := PayrollPeriodTransaction."Global Dimension 2 Code";
                PayrollCBS.Amount := PayrollPeriodTransaction.Amount;
                PayrollCBS."Gl Account" := PayrollPeriodTransaction."Journal Account Code";
                Employee.Get(PayrollPeriodTransaction."Employee Code");
                Employee.TestField("Passport Number");
                PayrollCBS."Fosa Account" := Employee."Passport Number";
                PayrollCBS."Employee Name" := Employee."Full Name";
                PayrollCBS."Bosa Number" := Employee."County of Origin";
                PayrollCBS."Transaction Type" := PayrollCBS."Transaction Type"::"Net Pay";
                PayrollCBS."Transaction Code" := PayrollPeriodTransaction."Transaction Code";
                PayrollCBS."Payroll Period" := PayrollPeriodTransaction."Payroll Period";
                if not PayrollCBS.Get(PayrollPeriodTransaction."Employee Code", PayrollPeriodTransaction."Transaction Code", PayrollPeriodTransaction."Payroll Period") then begin
                    LineNo := LineNo + 1;
                    PayrollCBS.Insert;
                end;
            until PayrollPeriodTransaction.Next = 0;
        end;

        if LineNo > 1 then begin
            Message('%1 Records have been transfered to CBS', LineNo);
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
        PayrollCBS: Record "Payroll CBS";
}

