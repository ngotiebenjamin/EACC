report 52203478 "Processing Only Report"
{
    ApplicationArea = All;
    Caption = 'Processing Only Report';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;

    Permissions = tabledata "Kenya Bank Branches" = RMID;
    dataset
    {
        dataitem("Employee Appraisal KRAs";"Employee Appraisal KRAs")
        {
            trigger OnAfterGetRecord()
            var
            BnkCode: Code[20];
            BrnchCode: Code[20];
            begin
                //if StrLen("Code") = 5 then begin
               Applicable := true;
                Modify();
                //end;
            end;

           
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
               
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
        NewCode: Code[20];
        ActTime: Time;
        Yesterday: Date;
        Mystep: Text[20];
        LeaveType: Record "Leave Types";
        BalAmount: Decimal;
        CurTransCode: Text[20];
        HRJobs: Record "HR Jobs";

        KenyabankCodes: Record "Kenya Bank Codes";
        KenyaBankBranches: Record "Kenya Bank Branches";
        PayrollEmployeeTransaction: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        PPPeriodTransaction: Record "Payroll Period Transaction";
        Bal: Decimal;
        Emp: Record Employee;
        InitTrans: Code[20];
   

    trigger OnPostReport()
    begin
        Message('Done');
    end;
 
}
