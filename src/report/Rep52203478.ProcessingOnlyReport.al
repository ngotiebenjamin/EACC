report 52203478 "Processing Only Report"
{
    ApplicationArea = All;
    Caption = 'Processing Only Report';
     UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    
    Permissions =tabledata "G/L Account" =RMID;
    dataset
    {
        dataitem("Payroll Period Transaction"; "Payroll Period Transaction")
        {
            trigger OnAfterGetRecord()
            var
            Factory: Codeunit IanSoftFactory;
            begin
                Case "Transaction Code" of
                    'BPAY':
                        begin
                            "Group Text" := 'ALLOWANCE';
                            "Group Order" := 1;
                            "Sub Group Order" := 1;
                        end;
                    'GPAY':
                        begin
                            "Group Text" := 'GROSS PAY';
                            "Group Order" := 4;
                            "Sub Group Order" := 1;
                        end;
                    'DEFCON':
                        begin
                             "Group Text" := 'TAX CALCULATIONS';
                            "Group Order" := 6;
                            "Sub Group Order" := 1;
                        end;
                    'PNSR':
                        begin
                            "Group Text" := 'TAX CALCULATIONS';
                            "Group Order" := 6;
                            "Sub Group Order" := 2;
                        end;
                    'PSNR':
                        begin
                            "Group Text" := 'TAX CALCULATIONS';
                            "Group Order" := 6;
                            "Sub Group Order" := 3;
                        end;
                    'MORG-RLF':
                        begin
                             "Group Text" := 'TAX CALCULATIONS';
                            "Group Order" := 6;
                            "Sub Group Order" := 9;
                        end;
                    'INSR':
                        begin
                             "Group Text" := 'TAX CALCULATIONS';
                            "Group Order" := 6;
                            "Sub Group Order" := 8;
                        end;
                    'PRECALC':
                        begin
                             "Group Text" := 'TAX CALCULATIONS';
                            "Group Order" := 6;
                            "Sub Group Order" := 5;
                        end;
                    'TXBP':
                        begin
                             "Group Text" := 'TAX CALCULATIONS';
                            "Group Order" := 6;
                            "Sub Group Order" := 6;
                        end;
                    'TXCHRG':
                        begin
                             "Group Text" := 'TAX CALCULATIONS';
                            "Group Order" := 6;
                            "Sub Group Order" := 7;
                        end;
                    'TOT-DED':
                        begin
                            "Group Text" := 'DEDUCTIONS';
                            "Group Order" := 8;
                            "Sub Group Order" := 9;
                        end;
                    'NPAY':
                        begin
                            "Group Text" := 'NET PAY';
                            "Group Order" := 9;
                            "Sub Group Order" := 0;
                        end;
                    else begin
                        if PayrollTransactionCode.Get("Transaction Code") then begin
                            if PayrollTransactionCode."Transaction Type" = PayrollTransactionCode."Transaction Type"::Income then begin
                                "Group Text" := 'ALLOWANCE';
                                "Group Order" := 3;
                                "Sub Group Order" := 0;
                            end;
                            if PayrollTransactionCode."Transaction Type" = PayrollTransactionCode."Transaction Type"::Deduction then begin
                                "Group Text" := 'DEDUCTION';
                                "Group Order" := 8;
                                "Sub Group Order" := 0;
                            end;
                        end;
                    end;
                end;
                Modify();
            end;
            trigger OnPreDataItem()
            begin
                setrange("Period Month",5);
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
    Mystep: Text[20];
        Emp: Record Employee;
        PayrollEmployeeTransaction: Record "Payroll Period Transaction";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        Bal: Decimal;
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
        Message('Done');
    end;
 
}
