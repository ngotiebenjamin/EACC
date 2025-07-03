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
                    'PRECALC':
                        begin
                            "P10 Allowance Type" := "P10 Allowance Type"::"Precalc Paye";
                            modify();
                        end;
                    'TXBP':
                        begin
                            "P10 Allowance Type" := "P10 Allowance Type"::"Taxable Pay";
                            modify();
                        end;
                    'TXCHRG':
                        begin
                            "P10 Allowance Type" := "P10 Allowance Type"::"Tax Charged";
                            modify();
                        end;
                    'PSNR':
                        begin
                            "P10 Allowance Type" := "P10 Allowance Type"::"Personal Relief";
                            modify();
                        end;
                    'SS083':
                        begin
                            "P10 Allowance Type" := "P10 Allowance Type"::PAYE;
                            modify();
                        end;
                    'GRAT',
                    'ED31':
                        begin
                            "P10 Allowance Type" := "P10 Allowance Type"::"Lump Sum Payment";
                            modify();
                        end;
                    'BPAY':
                        begin
                            "P10 Allowance Type" := "P10 Allowance Type"::Basic;
                            modify();
                        end;
                    'GPAY':
                        begin
                            "P10 Allowance Type" := "P10 Allowance Type"::"Gross Pay";
                            modify();
                        end;
                    'DEFCON':
                        begin
                            "P10 Allowance Type" := "P10 Allowance Type"::"Pension Contribution";
                            modify();
                        end;
                    'MORG-RL',
                    'ED306':
                        begin
                            "P10 Allowance Type" := "P10 Allowance Type"::"Mortgage Interest";
                            modify();
                        end;
                    'INSR',
                    'ED444':
                        begin
                            "P10 Allowance Type" := "P10 Allowance Type"::"Insurance Relief";
                            modify();
                        end;
                    'OOI':
                        begin
                            "P10 Allowance Type" := "P10 Allowance Type"::"Owner Occupier";
                            modify();
                        end;
                    'HOSP':
                        begin
                            "P10 Allowance Type" := "P10 Allowance Type"::"Home Ownership";
                            modify();
                        end;
                    else begin
                        if PayrollTransactionCode.Get("Transaction Code") then begin
                            if PayrollTransactionCode."P10 Allowance Type" <> PayrollTransactionCode."P10 Allowance Type"::" " then begin
                                "P10 Allowance Type" := PayrollTransactionCode."P10 Allowance Type";
                                Modify();
                            end;
                        end;
                    end;
                end;

            end;
            trigger OnPreDataItem()
            begin
                SetFilter("Transaction Code",'%1|%2','SS142')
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
