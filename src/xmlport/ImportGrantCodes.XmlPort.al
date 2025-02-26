/*xmlport 52203427 "Import Grant Codes"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Employee Donors"; "Employee Donors")
            {
                AutoReplace = false;
                AutoUpdate = true;
                XmlName = 'Imports';
                fieldelement(c1; "Employee Donors"."Employee No")
                {
                }
                fieldelement(c3; "Employee Donors"."Contract Line No")
                {
                }
                fieldelement(c2; "Employee Donors"."Donor Code")
                {
                }
                fieldelement(c4; "Employee Donors"."Grant Activity")
                {
                }
                fieldelement(C5; "Employee Donors"."Donor Name")
                {
                }
                fieldelement(C6; "Employee Donors".Percentage)
                {
                }
                fieldelement(C7; "Employee Donors"."Grant Status")
                {
                }
                fieldelement(c8; "Employee Donors"."Grant Type")
                {
                }
                fieldelement(c9; "Employee Donors"."System Inserted")
                {
                }

                trigger OnAfterInsertRecord()
                begin
                    "Employee Donors".Validate("Employee Donors"."Donor Code");
                    "Employee Donors".Percentage := 100;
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