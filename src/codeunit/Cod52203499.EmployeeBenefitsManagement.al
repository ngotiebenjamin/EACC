codeunit 52203499 "Employee Benefits Management"
{
    trigger OnRun()
    begin


    end;


    Procedure GenerateRepaymentSchedule(RequestHeader: Record "Request Header")
    var
       Window: Dialog;
        RepaymentShedule: Record "Repayment Schedule";
        LoanProducts: Record  "Loan Product Type";
        EntryNo: Integer;
        InstallmentNo: Code[20];
        EndDate: Date;
        PrincipleBalance: Decimal;
        StartDate: date;
        PrincipleAmnt: Decimal;
        InterestBalance: Decimal;
        LBalance: Decimal;
        TotalMRepay: Decimal;
        LPrincipal: Decimal;
        LInterest: Decimal;
        ExpectedDate: date;
        TempEDate: Date;
        AnniversaryDay: Integer;
        NextMonth: Integer;
        Year: Integer;
    begin
        RepaymentShedule.Reset();
        RepaymentShedule.SetRange("Request No.", RequestHeader."No.");
        if RepaymentShedule.FindSet()then RepaymentShedule.DeleteAll();
        Window.Open('Creating Schedule \#1##');
        LoanProducts.GET(RequestHeader."Loan Product");
        RequestHeader.TestField("Repayment Start Date");
        RepaymentShedule.Reset();
        if RepaymentShedule.FindLast()then EntryNo:=RepaymentShedule."Entry No." + 1
        else
            EntryNo:=1;
        PrincipleBalance:=RequestHeader."Amount Requested";
        StartDate:= RequestHeader."Repayment Start Date";
        EndDate:=CalcDate(Format(RequestHeader.Instalments) + 'M', StartDate);
        PrincipleAmnt:=0;
        PrincipleAmnt:=PrincipleBalance;
        InterestBalance:=0;
        LBalance:=PrincipleBalance;
        PrincipleAmnt:=PrincipleBalance;
        NextMonth:=0;
        Year:=0;
        REPEAT IF RequestHeader."Rate Type" = RequestHeader."Rate Type"::Amortised THEN BEGIN
                RequestHeader.TestField(Instalments);
                TotalMRepay:=ROUND((RequestHeader."Interest Rate" / 12 / 100) / (1 - POWER((1 + (RequestHeader."Interest Rate" / 12 / 100)), -(RequestHeader.Instalments))) * (PrincipleAmnt), 0.0001, '>');
                LInterest:=LBalance / 100 / 12 * RequestHeader."Interest Rate";
                LPrincipal:=TotalMRepay - LInterest;
            END;
            IF RequestHeader."Rate Type" = RequestHeader."Rate Type"::"Straight Line" THEN BEGIN
                RequestHeader.TESTFIELD(Instalments);
                LPrincipal:=PrincipleAmnt / RequestHeader.Instalments;
                LInterest:=(RequestHeader."Interest Rate" / 12 / 100) * PrincipleAmnt;
                LInterest:=LInterest;
            END;
            IF RequestHeader."Rate Type" = RequestHeader."Rate Type"::"Reducing Balance" THEN BEGIN
                RequestHeader.TESTFIELD(Instalments);
                LPrincipal:=PrincipleAmnt / RequestHeader.Instalments;
                LInterest:=(RequestHeader."Interest Rate" / 12 / 100) * LBalance;
                LInterest:=LInterest;
            END;
            LBalance:=LBalance - LPrincipal;
            ExpectedDate:=StartDate;
            InstallmentNo:=GetDocumentNo(StartDate);
            RepaymentShedule.INIT;
            RepaymentShedule."Entry No.":=EntryNo;
            EntryNo+=1;
            RepaymentShedule.Month:=InstallmentNo;
            RepaymentShedule."Expected Date":=StartDate;
            RepaymentShedule."Principal Amount":=LPrincipal;
            RepaymentShedule."Interest Amount":=LInterest;
            RepaymentShedule."Installment Amount":=LPrincipal + LInterest;
            RepaymentShedule."Running Balance":=LBalance;
            RepaymentShedule."Request No.":=RequestHeader."No.";
            RepaymentShedule.INSERT;
            StartDate:=CalcDate('1M', StartDate);
            Window.Update(1, InstallmentNo);
        UNTIL CalcDate('-CM', StartDate) = CalcDate('-CM', EndDate);
        Window.Close;
    end;
    procedure GetDocumentNo(ParseDate: Date)DocumentNo: Code[20]begin
        case Date2DMY(ParseDate, 2)of 1: DocumentNo:='JAN';
        2: DocumentNo:='FEB';
        3: DocumentNo:='MAR';
        4: DocumentNo:='APR';
        5: DocumentNo:='MAY';
        6: DocumentNo:='JUN';
        7: DocumentNo:='JUL';
        8: DocumentNo:='AUG';
        9: DocumentNo:='SEP';
        10: DocumentNo:='OCT';
        11: DocumentNo:='NOV';
        12: DocumentNo:='DEC';
        end;
        DocumentNo+=('-' + Format(Date2DMY(ParseDate, 3)));
        exit(DocumentNo);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling Ext", OnBeforesendRequestHeaderForApproval, '', false,false)]
    local procedure CheckMandatoryFields(var RequestHeader: Record "Request Header")
   var
   LoanProducts: Record  "Loan Product Type";
    begin
        RequestHeader.TESTFIELD("Request Type");
        RequestHeader.TESTFIELD("Employee No.");
        case RequestHeader."Request Type" of
            RequestHeader."Request Type"::"Car Loan",
            RequestHeader."Request Type"::Mortgage:
                begin
                     if RequestHeader."Loan Product" = '' then
            Error('Please select Loan Product');
        if RequestHeader."Repayment Start Date" = 0D then
            Error('Please select Repayment Start Date');
        if RequestHeader."Amount Requested" = 0 then
            Error('Please enter Amount');
        if RequestHeader."Instalments" = 0 then
            Error('Please enter Installments');
        if RequestHeader."Interest Rate" = 0 then
            Error('Please enter Interest Rate');
                end;
            else
                exit;
        end;
       
    end;
}
