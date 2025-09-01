report 52203637 "Remove UnWanted Interest"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem("Payroll Transaction Code"; "Payroll Transaction Code")
        {
            DataItemTableView = where("Sacco Interest" = const(true));
            dataitem("Payroll Employee Transaction"; "Payroll Employee Transaction")
            {
                DataItemLink = "Transaction Code" = field("Transaction Code");
                trigger OnAfterGetRecord()
                begin
                    "Payroll Employee Transaction".Delete(true);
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