/*xmlport 52203428 "Import Group Trainings"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Training Group Lines"; "Training Group Lines")
            {
                AutoReplace = false;
                AutoUpdate = true;
                XmlName = 'Imports';
                fieldelement(c1; "Training Group Lines"."Group No")
                {
                }
                fieldelement(c3; "Training Group Lines"."Employee No")
                {
                }
                fieldelement(c2; "Training Group Lines"."Employee Name")
                {
                }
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
        DividendCode := DDCode;
    end;
}

*/