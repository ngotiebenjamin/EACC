codeunit 52203463 "HR Make Leave Ledg. Entry"
{

    trigger OnRun()
    begin
    end;

    procedure CopyFromJnlLine(var InsCoverageLedgEntry: Record "Leave Ledger Entries"; var InsuranceJnlLine: Record "Leave Journal Line")
    begin
        InsCoverageLedgEntry."Entered By" := UserId;
        InsCoverageLedgEntry."Leave Year Code" := InsuranceJnlLine."Leave Calendar Code";
        InsCoverageLedgEntry."Employee No." := InsuranceJnlLine."Staff No.";
        InsCoverageLedgEntry."Employee Name" := InsuranceJnlLine."Staff Name";
        InsCoverageLedgEntry."Application No." := InsuranceJnlLine."Leave Application No.";
        InsCoverageLedgEntry."Leave Application No." := InsuranceJnlLine."Leave Application No.";
        InsCoverageLedgEntry."Posting Date" := InsuranceJnlLine."Posting Date";
        InsCoverageLedgEntry."Leave Entry Type" := InsuranceJnlLine."Leave Entry Type";
        InsCoverageLedgEntry."Leave Type" := InsuranceJnlLine."Leave Type";
        InsCoverageLedgEntry."Leave Approval Date" := InsuranceJnlLine."Leave Approval Date";
        if InsCoverageLedgEntry."Leave Approval Date" = 0D then
            InsCoverageLedgEntry."Leave Approval Date" := InsCoverageLedgEntry."Posting Date";
        InsCoverageLedgEntry."Document No." := InsuranceJnlLine."Document No.";
        if InsuranceJnlLine."Leave Entry Type" = InsuranceJnlLine."Leave Entry Type"::Negative then begin
            if InsuranceJnlLine."No. of Days" > 0 then
            InsCoverageLedgEntry.Quantity := InsuranceJnlLine."No. of Days"*-1
            else
            InsCoverageLedgEntry.Quantity := InsuranceJnlLine."No. of Days";
        end
        else begin
            InsCoverageLedgEntry.Quantity := abs(InsuranceJnlLine."No. of Days");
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

