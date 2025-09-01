report 52203640 "Clear Data"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem("General Ledger Setup"; "General Ledger Setup")
        {
            trigger OnAfterGetRecord()
            var
                LeaveRecall: Record "leave Recall";
            begin
                LeaveRecall.DeleteAll();
            end;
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