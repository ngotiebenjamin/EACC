report 52203595 "Send Leavers and Joiners"
{
    Caption = 'Send Leavers and Joiners';
    ProcessingOnly = true;
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    dataset
    {

    }  requestpage
    {
        layout
        {
            area(Content)
            {
                field("End Date"; EndDate)
                {
                    ApplicationArea = Basic;
                }
            }
        }

    }
    trigger OnPostReport()
    var

    begin
        if EndDate = 0D then
            EndDate := Today;
        Excel.FnGetEmployeesWithChanges(EndDate);
    end;
    var
        Excel:Codeunit "Create Excell File";
        EndDate: Date;

 
}
