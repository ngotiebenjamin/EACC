report 52203478 "Processing Only Report"
{
    ApplicationArea = All;
    Caption = 'Processing Only Report';
     UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    
    Permissions =tabledata "KRA List" =RMID;
    dataset
    {
        dataitem(Employee;Employee)
        {
           trigger OnAfterGetRecord()
           var
          
           begin
            Payperiod := DMY2Date(01,07,2025);
           if PayrollProcessing.IsIncrementMonth(Payperiod,"No.") then begin
                if PayrollProcessing.CheckIfChangeRequestExists("No.",Payperiod) then begin
                    MyPeople += "No." + ' ';
                end;
            end;
            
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
    MyPeople:Text;
    Payperiod: Date;
        ActTime: Time;
        Yesterday: Date;
        MyCount: Integer;
    Mystep: Text[20];
    PayrollProcessing: Codeunit "Payroll Processing";
    CurrBasicPay: Decimal;
    PrevBasicPay: Decimal;
    CurrentGrade: Integer;
    NewGrade: Integer;
    msg: Text[100];

        Emp: Record Employee;
        PayrollEmployeeTransaction: Record "Payroll Employee Transaction";
        PayrollEmployeeTransactionb: Record "Payroll Employee Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        Bal: Decimal;
        PPeriodTrans: Record "Payroll Period Transaction";
        SalaryScalePointers: Record "Salary Scale Pointers";
   
    trigger OnPostReport()
    begin
        Message(MyPeople);

    end;

    
 
}
