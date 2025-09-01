report 52203636 "Update Period Transactions"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    dataset
    {
        dataitem("Payroll Transaction Code"; "Payroll Transaction Code")
        {
            dataitem("Payroll Period Transaction"; "Payroll Period Transaction")
            {
                DataItemLink = "Transaction Code" = field("Transaction Code");
                trigger OnAfterGetRecord()
                begin
                    "P10 Allowance Type" := "Payroll Transaction Code"."P10 Allowance Type";
                    Modify();
                end;
            }
        }
    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {

            }
        }

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {

                }
            }
        }
    }

    var
        myInt: Integer;
}