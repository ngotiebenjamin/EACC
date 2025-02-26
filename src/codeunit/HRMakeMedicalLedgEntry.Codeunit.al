codeunit 52203464 "HR Make Medical Ledg. Entry"
{

    trigger OnRun()
    begin
    end;

    procedure CopyFromJnlLine(var InsCoverageLedgEntry: Record "Medical Ledger Entries"; var InsuranceJnlLine: Record "Medical Journal Line")
    begin
        InsCoverageLedgEntry."Entered By" := UserId;
        InsCoverageLedgEntry."Medical Year Code" := InsuranceJnlLine."Medical Calendar Code";
        InsCoverageLedgEntry."Employee No." := InsuranceJnlLine."Staff No.";
        InsCoverageLedgEntry."Employee Name" := InsuranceJnlLine."Staff Name";
        InsCoverageLedgEntry."Application No." := InsuranceJnlLine."Medical Application No.";
        InsCoverageLedgEntry."Medical Application No." := InsuranceJnlLine."Medical Application No.";
        InsCoverageLedgEntry."Posting Date" := InsuranceJnlLine."Posting Date";
        InsCoverageLedgEntry."Medical Entry Type" := InsuranceJnlLine."Medical Entry Type";
        InsCoverageLedgEntry."Cover Type" := InsuranceJnlLine."Medical Type";
        InsCoverageLedgEntry."Receipt Approval Date" := InsuranceJnlLine."Medical Approval Date";
        if InsCoverageLedgEntry."Receipt Approval Date" = 0D then
            InsCoverageLedgEntry."Receipt Approval Date" := InsCoverageLedgEntry."Posting Date";
        InsCoverageLedgEntry."Document No." := InsuranceJnlLine."Document No.";
        if InsuranceJnlLine."Medical Entry Type" = InsuranceJnlLine."Medical Entry Type"::Negative then
            InsCoverageLedgEntry.Amount := -InsuranceJnlLine.Amount
        else begin
            InsCoverageLedgEntry.Amount := InsuranceJnlLine.Amount;
        end;
        InsCoverageLedgEntry.Description := InsuranceJnlLine.Description;
        InsCoverageLedgEntry."Global Dimension 1 Code" := InsuranceJnlLine."Global Dimension 1 Code";
        InsCoverageLedgEntry."Global Dimension 2 Code" := InsuranceJnlLine."Global Dimension 2 Code";
        InsCoverageLedgEntry."Journal Batch Name" := InsuranceJnlLine."Journal Batch Name";
        InsCoverageLedgEntry."Start Date" := InsuranceJnlLine."Start Date";
        InsCoverageLedgEntry."End Date" := InsuranceJnlLine."End Date";
    end;

    procedure CopyFromInsuranceCard()
    begin
        /*WITH InsCoverageLedgEntry DO BEGIN
          "FA Class Code" := Insurance."FA Class Code";
          "FA Subclass Code" := Insurance."FA Subclass Code";
          "FA Location Code" := Insurance."FA Location Code";
          "Location Code" := Insurance."Location Code";
        END;*/

    end;

    procedure SetDisposedFA(FANo: Code[20]): Boolean
    var
        FASetup: Record "HR Setup";
    begin
        /*FASetup.GET;
        FASetup.TESTFIELD("Insurance Depr. Book");
        IF FADeprBook.GET(FANo,FASetup."Insurance Depr. Book") THEN
          EXIT(FADeprBook."Disposal Date" > 0D)
        ELSE
          EXIT(FALSE);
         */

    end;

    procedure UpdateLeaveApp(LeaveCode: Code[20]; Status: Option)
    var
        LeaveApplication: Record "leave Application";
    begin
    end;
}

