report 52203478 "Processing Only Report"
{
    ApplicationArea = All;
    Caption = 'Processing Only Report';
     UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    
    Permissions =tabledata "KRA List" =RMID;
    dataset
    {
        dataitem("Payroll Period Transaction";"Payroll Period Transaction")
        {
           trigger OnAfterGetRecord()
           var
           PayrollSalaryCard: Record "Payroll Salary Card";
           begin
            PayrollEmployeeTransaction.Reset();
            PayrollEmployeeTransaction.SetRange("Employee Code", "Payroll Period Transaction"."Employee Code");
            PayrollEmployeeTransaction.SetRange("Transaction Code", "Payroll Period Transaction"."Transaction Code");
            if PayrollEmployeeTransaction.FindFirst() then begin
                 PayrollEmployeeTransaction.Delete();
                 MyCount := MyCount + 1;
            end;
           
           end; 
           trigger OnPreDataItem()
           begin
           SetRange("Transaction Code",'ED12');
           SetRange("Period Month",6);
              SetRange("Period Year",2025);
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
        ActTime: Time;
        Yesterday: Date;
        MyCount: Integer;
    Mystep: Text[20];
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
     local Procedure GetEmployeeNo("User Id": Code[50]):code[20]
    var
    UserSetup: Record "User Setup";
    begin
        UserSetup.Get("User Id");
        if UserSetup."Employee No." = '' then
            Error('Employee No. is not defined for this User Id %1.', "User Id");
        exit(UserSetup."Employee No.");
    end;
    trigger OnPostReport()
    begin
        if MyCount > 0 then
            Message('Deleted %1 records from Payroll Employee Transaction.', MyCount)
        else
            Message('No records were deleted from Payroll Employee Transaction.');
        
        // Additional logic can be added here if needed after report processing.
    end;

    
 
}
