report 52203555 "Payroll Payslip"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Payroll Payslip.rdlc';

    dataset
    {
        dataitem("Payroll Salary Card"; "Payroll Salary Card")
        {
            column(No; "Payroll Salary Card"."Employee Code")
            {
            }
            column(Surname; HrEmployee."First Name")
            {
            }
            column(FirstName; HrEmployee."Middle Name")
            {
            }
            column(Lastname; HrEmployee."Last Name")
            {
            }
            column(FullName; HrEmployee."Full Name")
            {
            }
            column(CName; CompanyInfo.Name)
            {
            }
            column(CAddress; CompanyInfo.Address)
            {
            }
            column(CPic; CompanyInfo.Picture)
            {
            }
            column(PeriodName; PeriodName)
            {
            }
            column(PINNo; HrEmployee."KRA Number")
            {
            }
            column(NSSFNo; HrEmployee."NSSF Number")
            {
            }
            column(NHIFNo; HrEmployee."NHIF Number")
            {
            }
            column(BankName; HrEmployee."Bank Branch No.")
            {
            }
            column(BranchName; HrEmployee."Bank Branch No.")
            {
            }
            column(Department; HrEmployee."Global Dimension 2 Code")
            {
            }
            column(UserId; UserId)
            {
            }
            column(MedicalSchemeBalance; HrEmployee.Village)
            {
            }
            column(CummulativePension_PayrollEmployee; HrEmployee."Sub-Location")
            {
            }
            column(IDNo_PayrollEmployee; HrEmployee."National ID")
            {
            }
            column(BankAccNo; HrEmployee."Bank Account No.")
            {
            }
            column(PayslipMessage_PayrollEmployee; HrEmployee."Reason For Pay Suspension")
            {
            }
            column(RetirementAge; RetirementAge)
            {
            }
            column(PayslipMessage; PayslipMessage)
            {
            }
            column(LeaveBalance; LeaveBalance)
            {
            }
            column(Age_; Age_)
            {
            }
            column(TotalDeductions; TotalDeductions)
            {
            }
            dataitem("prPeriod Transactions."; "Payroll Period Transaction")
            {
                DataItemLink = "Employee Code" = FIELD("Employee Code"), "Payroll Period" = FIELD("Period Filter");
                DataItemTableView = ORDER(Ascending);
                column(TCode; "Transaction Code")
                {
                }
                column(TName; "Transaction Name")
                {
                }
                column(Grouping; "Group Order")
                {
                }
                column(TBalances; Balance)
                {
                }
                column(SubGroupOrder; "prPeriod Transactions."."Sub Group Order")
                {
                }
                column(Amount; Amount)
                {
                }
                column(OriginalAmount_prPeriodTransactions; "prPeriod Transactions."."Original Amount")
                {
                }
                column(PeriodMonth_prPeriodTransactions; "Period Month")
                {
                }
                column(PeriodYear_prPeriodTransactions; "Period Year")
                {
                }
                column(PayrollPeriod_prPeriodTransactions; "prPeriod Transactions."."Payroll Period")
                {
                }
                column(bal2; bal2)
                {
                }

                trigger OnAfterGetRecord()
                begin

                    PayrollCalender.Reset();
                    PayrollCalender.SetRange(PayrollCalender."Start Date", currentPeriod);
                    if PayrollCalender.FindLast then begin
                        PeriodName := PayrollCalender."Period Name" + '-' + Format(PayrollCalender."Period Year");
                    end;

                    MedicalBalance := 0;


                    if ("prPeriod Transactions."."Transaction Code" = 'D01') or ("prPeriod Transactions."."Transaction Code" = 'D04') or
                      ("prPeriod Transactions."."Transaction Code" = 'D05') or ("prPeriod Transactions."."Transaction Code" = 'D06') or
                      ("prPeriod Transactions."."Transaction Code" = 'D09') then
                        bal2 := "prPeriod Transactions.".Balance + "prPeriod Transactions.".Amount
                    else
                        bal2 := "prPeriod Transactions."."Original Amount";


                    //IF "prPeriod Transactions."."Transaction Code"='TOT-DED' THEN
                    //CurrReport.SKIP;
                end;

                trigger OnPreDataItem()
                begin
                    /*
                    IF "Payroll Period"<>0D THEN BEGIN
                      currentPeriod:="Payroll Period";
                    END;
                    
                    "prPeriod Transactions.".SETFILTER("prPeriod Transactions."."Payroll Period",FORMAT(currentPeriod));
                    */

                end;
            }

            trigger OnAfterGetRecord()
            begin
                /* PayrollCalender.Reset();
                 PayrollCalender.SETRANGE(PayrollCalender.Closed,FALSE);
                 IF PayrollCalender.FINDLAST THEN BEGIN
                   currentPeriod:=PayrollCalender."Date Opened";
                 END;
                 */
                LeaveBalance := 0;
                GenSetUp.Get;
                RetirementAge := GenSetUp."Retirement Age";
                HrEmployee.Reset();
                HrEmployee.SetRange(HrEmployee."No.", "Payroll Salary Card"."Employee Code");
                if HrEmployee.Find('-') then begin
                    // HrEmployee.CALCFIELDS("Annual Leave Account");
                    // LeaveBalance:=HrEmployee."Annual Leave Account";
                end;
                prPeriodTrans.Reset();
                prPeriodTrans.SetRange(prPeriodTrans."Employee Code", "Payroll Salary Card"."Employee Code");
                prPeriodTrans.SetRange(prPeriodTrans."Payroll Period", currentPeriod);
                prPeriodTrans.SetFilter(prPeriodTrans."Group Text", '%1|%2', 'DEDUCTIONS', 'STATUTORIES');
                if prPeriodTrans.Find('-') then begin
                    prPeriodTrans.CalcSums(Amount);
                    TotalDeductions := prPeriodTrans.Amount;
                end;
                if HREmployees.Get("Payroll Salary Card"."Employee Code") then begin
                    Age_ := Dates.DetermineAge(HREmployees."Birth Date", Today);
                end;

            end;

            trigger OnPreDataItem()
            begin
                TotalDeductions := 0;

                PayrollCalender.Reset();
                PayrollCalender.SetRange(PayrollCalender.Closed, false);
                if PayrollCalender.FindFirst() then begin
                    currentPeriod := PayrollCalender."Start Date";
                end;

                //MESSAGE(FORMAT(currentPeriod));
                SetFilter("Period Filter", '%1', currentPeriod);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        // IF UserSetup.GET(USERID) THEN BEGIN
        //  IF NOT UserSetup."View Payroll" THEN
        //    ERROR(PemissionDenied);
        // END ELSE BEGIN
        //  ERROR(UserNotFound,USERID);
        // END;
    end;

    trigger OnPreReport()
    begin
        CompanyInfo.Get;
        CompanyInfo.CalcFields(CompanyInfo.Picture);

        /*PayrollEmp.Reset();
        PayrollEmp.SETRANGE(PayrollEmp.Status,PayrollEmp.Status::Active);
        IF PayrollEmp.FindFirst() then BEGIN
          PayrollCalender.Reset();
          PayrollCalender.SETRANGE(PayrollCalender."Date Opened",PayrollEmp."Date Filter");
          IF PayrollCalender.FINDLAST THEN BEGIN
               PeriodName:=PayrollCalender."Period Name";
          END;
        END;*/

    end;

    var
        CompanyInfo: Record "Company Information";
        PayrollCalender: Record "Payroll Periods";
        "Payroll Period": Date;
        PeriodName: Text;
        PayrollEmp: Record Employee;
        UserNotFound: Label 'User Setup %1 not found.';
        PemissionDenied: Label 'User Account is not Setup for Payroll Use. Contact System Administrator.';
        UserSetup: Record "User Setup";
        HrEmployee: Record Employee;
        MedicalBalance: Decimal;
        RetirementAge: DateFormula;
        PayslipMessage: Text;
        LeaveBalance: Decimal;
        GenSetUp: Record "Human Resources Setup";
        TotalDeductions: Decimal;
        bal2: Decimal;
        prPeriodTrans: Record "Payroll Period Transaction";
        HREmployees: Record Employee;
        Age_: Text[80];
        Dates: Codeunit "HR Dates";
        currentPeriod: Date;
}

