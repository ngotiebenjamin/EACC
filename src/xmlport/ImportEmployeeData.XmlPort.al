/*xmlport 52203426 "Import Employee Data"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Update Employee Data"; "Update Employee Data")
            {
                AutoReplace = true;
                AutoUpdate = false;
                XmlName = 'Imports';
                fieldelement(c1; "Update Employee Data"."Emp No.")
                {
                }
                fieldelement(c2; "Update Employee Data"."E-mial")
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
        UpdateEmployeeData.Reset();
        if UpdateEmployeeData.Find then
            UpdateEmployeeData.DeleteAll;
        Commit;
    end;

    trigger OnPostXmlPort()
    begin

        UpdateEmployeeData.Reset();
        if UpdateEmployeeData.FindSet then begin
            repeat
                if Employee.Get(UpdateEmployeeData."Emp No.") then begin
                    Employee."Company E-Mail" := UpdateEmployeeData."E-mial";
                    Employee.Modify();
                end;
            until UpdateEmployeeData.Next = 0;
        end;
        Message('Done');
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
        UpdateEmployeeData: Record "Update Employee Data";

    procedure SetDivCode(DDCode: Code[50])
    begin
        DividendCode := DDCode;
    end;
}

*/