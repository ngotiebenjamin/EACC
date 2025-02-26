/*xmlport 52203429 "Import Medical Expense"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Medical Adjustment Line";"Medical Adjustment Line")
            {
                AutoReplace = true;
                AutoUpdate = false;
                XmlName = 'Imports';
                fieldelement(c1;"Medical Adjustment Line"."No.")
                {
                }
                fieldelement(c2;"Medical Adjustment Line"."Employee No.")
                {
                }
                fieldelement(c4;"Medical Adjustment Line"."Employee Name")
                {
                }
                fieldelement(c3;"Medical Adjustment Line".Amount)
                {
                }

                trigger OnAfterInsertRecord()
                begin
                    if not Employee.Get("Medical Adjustment Line"."Employee No.") then
                      Error('Employee No %1 cannot be found in employee table',"Medical Adjustment Line"."Employee No.");
                    if Employee.Get("Medical Adjustment Line"."Employee No.") then
                      Employee.TestField(Status,Employee.Status::Active);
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

    trigger OnPostXmlPort()
    begin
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
        DividendCode:=DDCode;
    end;
}

*/