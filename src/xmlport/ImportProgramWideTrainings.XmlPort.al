/*xmlport 52203430 "Import Program Wide Trainings"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Program Training Lines"; "Program Training Lines")
            {
                AutoReplace = false;
                AutoUpdate = true;
                XmlName = 'Imports';
                fieldelement(c1; "Program Training Lines"."Group No")
                {
                }
                fieldelement(c3; "Program Training Lines"."Employee No")
                {
                }
                fieldelement(c2; "Program Training Lines"."Employee Name")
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