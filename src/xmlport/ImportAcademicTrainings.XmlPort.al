/*xmlport 52203423 "Import Academic Trainings"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Academic Training"; "Academic Training")
            {
                AutoReplace = false;
                AutoUpdate = true;
                XmlName = 'Imports';
                fieldelement(c13; "Academic Training"."Employee No")
                {
                }
                fieldelement(c14; "Academic Training"."Employee Name")
                {
                }
                fieldelement(c1; "Academic Training"."Group Training No")
                {
                }
                fieldelement(c2; "Academic Training"."Target Group")
                {
                }
                fieldelement(c3; "Academic Training".Trainer)
                {
                }
                fieldelement(c4; "Academic Training"."Nature of training")
                {
                }
                fieldelement(c5; "Academic Training"."Training Type")
                {
                }
                fieldelement(c6; "Academic Training"."Training Category")
                {
                }
                fieldelement(c7; "Academic Training"."Training Need")
                {
                }
                fieldelement(c8; "Academic Training"."Training Need Description")
                {
                }
                fieldelement(c9; "Academic Training"."Expected Start Date")
                {
                }
                fieldelement(c10; "Academic Training"."Expected End Date")
                {
                }
                fieldelement(c11; "Academic Training".Institution)
                {
                }
                fieldelement(c12; "Academic Training".Venue)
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

*/xmlport 52203423 "Import Academic Trainings"
{
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Academic Training"; "Academic Training")
            {
                AutoReplace = false;
                AutoUpdate = true;
                XmlName = 'Imports';
                fieldelement(c13; "Academic Training"."Employee No")
                {
                }
                fieldelement(c14; "Academic Training"."Employee Name")
                {
                }
                fieldelement(c1; "Academic Training"."Group Training No")
                {
                }
                fieldelement(c2; "Academic Training"."Target Group")
                {
                }
                fieldelement(c3; "Academic Training".Trainer)
                {
                }
                fieldelement(c4; "Academic Training"."Nature of training")
                {
                }
                fieldelement(c5; "Academic Training"."Training Type")
                {
                }
                fieldelement(c6; "Academic Training"."Training Category")
                {
                }
                fieldelement(c7; "Academic Training"."Training Need")
                {
                }
                fieldelement(c8; "Academic Training"."Training Need Description")
                {
                }
                fieldelement(c9; "Academic Training"."Expected Start Date")
                {
                }
                fieldelement(c10; "Academic Training"."Expected End Date")
                {
                }
                fieldelement(c11; "Academic Training".Institution)
                {
                }
                fieldelement(c12; "Academic Training".Venue)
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

