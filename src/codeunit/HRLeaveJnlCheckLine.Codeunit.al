codeunit 52203457 "HR Leave Jnl.- Check Line"
{
    TableNo = "Leave Journal Line";

    trigger OnRun()
    var
        TempJnlLineDim: Record "Journal Line Dimension" temporary;
    begin
        GLSetup.Get;
        if rec."Global Dimension 1 Code" <> '' then begin
            TempJnlLineDim."Table ID" := DATABASE::"Leave Journal Line";
            TempJnlLineDim."Journal Template Name" := Rec."Journal Template Name";
            TempJnlLineDim."Journal Batch Name" := Rec."Journal Batch Name";
            TempJnlLineDim."Journal Line No." := Rec."Line No.";
            TempJnlLineDim."Dimension Code" := GLSetup."Global Dimension 1 Code";
            TempJnlLineDim."Dimension Value Code" := Rec."Global Dimension 1 Code";
            TempJnlLineDim.Insert;
        end;
        if Rec."Global Dimension 2 Code" <> '' then begin
            TempJnlLineDim."Table ID" := DATABASE::"Leave Journal Line";
            TempJnlLineDim."Journal Template Name" := Rec."Journal Template Name";
            TempJnlLineDim."Journal Batch Name" := Rec."Journal Batch Name";
            TempJnlLineDim."Journal Line No." := Rec."Line No.";
            TempJnlLineDim."Dimension Code" := GLSetup."Global Dimension 2 Code";
            TempJnlLineDim."Dimension Value Code" := Rec."Global Dimension 2 Code";
            TempJnlLineDim.Insert;
        end;
        RunCheck(Rec, TempJnlLineDim);
    end;

    var
        Text000: Label 'The combination of dimensions used in %1 %2, %3, %4 is blocked. %5';
        Text001: Label 'A dimension used in %1 %2, %3, %4 has caused an error. %5';
        GLSetup: Record "General Ledger Setup";
        FASetup: Record "HR Setup";
        DimMgt: Codeunit DimensionManagement;
        CallNo: Integer;
        Text002: Label 'The Posting Date Must be within the open leave periods';
        Text003: Label 'The Posting Date Must be within the allowed Setup date';
        LeaveEntries: Record "Medical Ledger Entries";
        Text004: Label 'The Allocation of Leave days has been done for the period';
        HRLeaveCal: Record "Medical Calendar";

    procedure RunCheck(var InsuranceJnlLine: Record "Leave Journal Line"; var JnlLineDim: Record "Journal Line Dimension")
    var
        TableID: array[10] of Integer;
        No: array[10] of Code[20];
    begin
        if InsuranceJnlLine."Leave Entry Type" = InsuranceJnlLine."Leave Entry Type"::Negative then begin
            InsuranceJnlLine.TestField("Leave Calendar Code");
        end;

        InsuranceJnlLine.TestField("Document No.");
        InsuranceJnlLine.TestField("Posting Date");
        InsuranceJnlLine.TestField("Staff No.");
        CallNo := 1;

        No[1] := InsuranceJnlLine."Leave Calendar Code";


        //ValidatePostingDate(InsuranceJnlLine);
    end;

    procedure ValidatePostingDate(var InsuranceJnlLine: Record "Medical Journal Line")
    begin
        if InsuranceJnlLine."Medical Entry Type" = InsuranceJnlLine."Medical Entry Type"::Negative then begin
            InsuranceJnlLine.TestField("Medical Calendar Code");
        end;
        InsuranceJnlLine.TestField("Document No.");
        InsuranceJnlLine.TestField("Posting Date");
        InsuranceJnlLine.TestField("Staff No.");
        if (InsuranceJnlLine."Posting Date" < InsuranceJnlLine."Medical Period Start Date") or
           (InsuranceJnlLine."Posting Date" > InsuranceJnlLine."Medical Period End Date") then
            // ERROR(FORMAT(Text002));



            FASetup.Get();
        //Dann
        fn_HRCalendar;

        if not (InsuranceJnlLine."Medical Entry Type" in [InsuranceJnlLine."Medical Entry Type"::OpeinigBalance]) then
            if (HRLeaveCal."Start Date" <> 0D) and (HRLeaveCal."End Date" <> 0D) then begin
                if (InsuranceJnlLine."Posting Date" < HRLeaveCal."Start Date") or
                   (InsuranceJnlLine."Posting Date" > HRLeaveCal."End Date") then
                    Error(Format(Text003));
            end;
    end;

    local procedure fn_HRCalendar()
    begin
        HRLeaveCal.Reset();
        HRLeaveCal.SetRange(HRLeaveCal."Current Leave Calendar", true);
        if not HRLeaveCal.Find('-') then Error('HR Calendar not created');
    end;
}

