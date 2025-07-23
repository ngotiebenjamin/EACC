report 52203478 "Processing Only Report"
{
    ApplicationArea = All;
    Caption = 'Processing Only Report';
     UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    
    dataset
    {
       
        dataitem(Employee;Employee)
        {
            trigger OnAfterGetRecord()
            begin
                Validate("Employee Status");
                Modify();
              
                end;
                trigger OnPreDataItem()
                begin
                    
                end;
        }
        
    }
    
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                }
            }
        }
        actions
        {
            area(Processing)
            {
            }
        }
    }
    var
    Result: Text;
    Payperiod: Date;
    PayrollPeriodTransaction: Record "Payroll Period Transaction";
   ParentTransaction: Record "Payroll Parent Transaction";
    TransactionSum: Decimal;
    TransactionCount: Integer;
    Agg: Decimal;
    PayrollTransactionCode: Record "Payroll Transaction Code";
    GrossPay: Decimal;
    TotalDeductions: Decimal;
    NetPay: Decimal;
    NonCashBenefit: Decimal;
    npay: Decimal;
   
    trigger OnPostReport()
    var
    begin
    
      
        Message(Result);

    end;

    
 
}
