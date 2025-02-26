/*xmlport 52203431 "Import Users."
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement(User; User)
            {
                AutoReplace = true;
                AutoUpdate = false;
                XmlName = 'Imports';
                fieldelement(c1; User."User Name")
                {
                }
                fieldelement(c2; User."Full Name")
                {
                }

                trigger OnAfterInsertRecord()
                begin
                    // IF NOT Employee.GET("Payroll EDs Upload"."Payroll No.") THEN
                    //  ERROR('Employee No %1 cannot be found in employee table',"Payroll EDs Upload"."Payroll No.");
                    // IF Employee.GET("Payroll EDs Upload"."Payroll No.") THEN
                    //  Employee.TESTFIELD(Status,Employee.Status::Active);
                end;
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    trigger OnInitXmlPort()
    begin
        PayrollEDsUpload.Reset();
        if PayrollEDsUpload.Find then
            PayrollEDsUpload.DeleteAll;
        Commit;
    end;

    trigger OnPostXmlPort()
    begin

        // PayrollEDsUpload.Reset();
        // PayrollEDsUpload.SETRANGE(Appplied,FALSE);
        // IF PayrollEDsUpload.FindFirst() then
        //  BEGIN
        //    REPEAT
        //      IF Employee.GET(PayrollEDsUpload."Payroll No.") THEN
        //        BEGIN
        //          IF NOT (Employee.Status IN [Employee.Status::Active]) THEN
        //            ErrorMessages+=Employee."No."+ ' Reason : Employee is not active';
        //        END;
        //      IF NOT Employee.GET(PayrollEDsUpload."Payroll No.") THEN
        //        BEGIN
        //          ErrorMessages+=Employee."No."+ ' Reason : Employee does not exist';
        //        END;
        //    UNTIL PayrollEDsUpload.NEXT=0;
        //  END;
        //
        // // IF ErrorMessages<>'' THEN
        //
        //
        //
        // PayrollEDsUpload.Reset();
        // PayrollEDsUpload.SETRANGE(Appplied,FALSE);
        // IF PayrollEDsUpload.FindFirst() then BEGIN
        //  REPEAT
        //
        //      PayrollEmployeeTransactions.INIT;
        //      PayrollEmployeeTransactions."Transaction Code":=PayrollEDsUpload."Transaction Code";
        //      PayrollEmployeeTransactions.VALIDATE("Transaction Code");
        //      PayrollEmployeeTransactions.Amount:=PayrollEDsUpload.Amount;
        //      PayrollEmployeeTransactions.Balance:=PayrollEDsUpload."Loan Balance";
        //      PayrollEmployeeTransactions."Loan Number":=PayrollEDsUpload."Loan No.";
        //      PayrollEmployeeTransactions."Employee Code":=PayrollEDsUpload."Payroll No.";
        //      PayrollEmployeeTransactions.VALIDATE("Payroll Period",PayrollEDsUpload."Period Code");
        //      PeriodMonth:=DATE2DMY(PayrollEDsUpload."Period Code",2);
        //      PeriodYear:=DATE2DMY(PayrollEDsUpload."Period Code",3);
        //      IF NOT PayrollEmployeeTransactions.GET(PayrollEDsUpload."Payroll No.",PayrollEDsUpload."Transaction Code",
        //                                             PayrollEDsUpload."Period Code",PeriodMonth,PeriodYear) THEN
        //        PayrollEmployeeTransactions.INSERT(TRUE)
        //      ELSE
        //        BEGIN
        //          IF PayrollEmployeeTransactions.GET(PayrollEDsUpload."Payroll No.",PayrollEDsUpload."Transaction Code",
        //                                             PayrollEDsUpload."Period Code",PeriodMonth,PeriodYear) THEN
        //                                             BEGIN
        //                                              PayrollEmployeeTransactions.Amount:=PayrollEDsUpload.Amount;
        //                                              PayrollEmployeeTransactions.MODIFY(TRUE);
        //                                             END;
        //        END;
        //
        //      PayrollEDsUpload.Appplied:=TRUE;
        //      PayrollEDsUpload.MODIFY;
        //  UNTIL PayrollEDsUpload.NEXT = 0;
        // END;
        Message('DONE');
    end;

    var
        DividendCode: Code[20];
        Vendor: Record Vendor;
        PayrollEDsUpload: Record "Payroll EDs Upload";
        PayrollEmployeeTransactions: Record "Payroll Employee Transaction";
        ObjTransCode: Record "Payroll Transaction Code";
        PayrollEmployeeTransactionsCopy: Record "Payroll Employee Transaction";
        Employee: Record Employee;
        LoanCode: Code[50];
        InterestCode: Code[50];
        PeriodMonth: Integer;
        PeriodYear: Integer;
        ErrorMessages: Text;

    procedure SetDivCode(DDCode: Code[50])
    begin
        // DividendCode:=DDCode;
    end;
}

*/