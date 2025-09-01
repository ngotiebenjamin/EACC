/*xmlport 52203424 "Import Bonus"
{
    Caption = 'Import Payroll';
    Direction = Import;
    FieldDelimiter = '<None>';
    FieldSeparator = '<TAB>';
    Format = VariableText;
    FormatEvaluate = Legacy;
    TextEncoding = WINDOWS;

    schema
    {
        textelement(Root)
        {
            tableelement("Payroll Import Bonus Buffer"; "Payroll Import Bonus Buffer")
            {
                XmlName = 'PayrollBuffer';
                fieldelement(Amount; "Payroll Import Bonus Buffer"."Employee No")
                {
                }
                fieldelement(Account; "Payroll Import Bonus Buffer"."Transaction Code")
                {
                }
                fieldelement(PostingDate; "Payroll Import Bonus Buffer"."Payroll Period")
                {
                }
                fieldelement(Description; "Payroll Import Bonus Buffer".Amount)
                {
                }

                trigger OnAfterInsertRecord()
                begin
                    PayrollEmployeeTransaction.Init;
                    PayrollEmployeeTransaction.Validate("Employee Code", "Payroll Import Bonus Buffer"."Employee No");
                    PayrollEmployeeTransaction.Validate("Transaction Code", "Payroll Import Bonus Buffer"."Transaction Code");
                    PayrollEmployeeTransaction.Validate("Payroll Period", "Payroll Import Bonus Buffer"."Payroll Period");
                    PayrollEmployeeTransaction.Validate(Amount, "Payroll Import Bonus Buffer".Amount);
                    if not PayrollEmployeeTransaction.Get("Payroll Import Bonus Buffer"."Employee No",
                                                      "Payroll Import Bonus Buffer"."Transaction Code",
                                                      "Payroll Import Bonus Buffer"."Payroll Period",
                                                      Date2DMY("Payroll Import Bonus Buffer"."Payroll Period", 2),
                                                      Date2DMY("Payroll Import Bonus Buffer"."Payroll Period", 3)) then
                        PayrollEmployeeTransaction.Insert
                    else
                        if PayrollEmployeeTransaction.Get("Payroll Import Bonus Buffer"."Employee No",
                                                        "Payroll Import Bonus Buffer"."Transaction Code",
                                                        "Payroll Import Bonus Buffer"."Payroll Period",
                                                        Date2DMY("Payroll Import Bonus Buffer"."Payroll Period", 2),
                                                        Date2DMY("Payroll Import Bonus Buffer"."Payroll Period", 3)) then
                            PayrollEmployeeTransaction.Modify(true);
                end;

                trigger OnBeforeInsertRecord()
                begin
                    I += 1;
                    "Payroll Import Bonus Buffer"."Entry No." := I;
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
        I := 0;
        PayrollImportBonusBuffer.Reset();
        PayrollImportBonusBuffer.DeleteAll;
    end;

    var
        I: Integer;
        PayrollImportBonusBuffer: Record "Payroll Import Bonus Buffer";
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
}

*/