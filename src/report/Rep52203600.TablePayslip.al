report 52203600 TablePayslip
{
    Caption = 'Payslip';
      RDLCLayout = './ssrs/TablePayslip.rdl';
    dataset
    {
        dataitem("Payroll Salary Card"; "Payroll Salary Card")
        {
            RequestFilterFields = "Employee Code";
            
            column(No; "Payroll Salary Card"."Employee Code")
            {
            }
           
               column(CompanyPicture; CompanyInfo.Picture)
            {

            }
            column(CompanyAddress1; CompanyAddr[1])
            {
            }
            column(CompanyAddress2; CompanyAddr[2])
            {
            }
            column(CompanyAddress3; CompanyAddr[3])
            {
            }
            column(CompanyAddress4; CompanyAddr[4])
            {
            }
            column(CompanyAddress5; CompanyAddr[5])
            {
            }
            column(CompanyAddress6; CompanyAddr[6])
            {
            }
            column(CompanyAddress7; CompanyAddr[7])
            {
            }
            column(CompanyAddress8; CompanyAddr[8])
            {
            }
            column(PeriodName; PeriodName)
            {
            }
            
            column(UserId; UserId)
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
            column(Age_; AgeTxt)
            {
            }
            column(TotalDeductions; TotalDeductions)
            {
            }
           dataitem(Employee; Employee)
           {
            DataItemLinkReference = "Payroll Salary Card";
            DataItemLink = "No." = FIELD("Employee Code");
            column(strEmpName; strEmpName)
            {
            }
             column(Surname; "First Name")
            {
            }
            column(FirstName; "Middle Name")
            {
            }
            column(Lastname; "Last Name")
            {
            }
            column(FullName; "Full Name")
            {
            }
            column(BankName; "Bank Name")
            {
            }
            column(BranchName; "Branch Name")
            {
            }
            column(DepartmentName; "Department Name")
            {
            }
            column(DirectorateName; "Directorate Name")
            {
            }
            column(DivisionName; "Division Name")
            {
            }
          
            column(SupervisorOneName; "Supervisor One Name")
            {
            }
            column(Supervisor2Name; "Supervisor[2] Name")
            {
            }
          
            column(MiddleName; "Middle Name")
            {
            }
            column(SearchName; "Search Name")
            {
            }
            column(BankAccountNo; "Bank Account No.")
            {
            }
            column(BankBranchNo; "Bank Branch No.")
            {
            }
            column(BankCode; "Bank Code")
            {
            }
             column(MedicalSchemeBalance; Village)
            {
            }
            column(CummulativePension_PayrollEmployee; "Sub-Location")
            {
            }
            column(IDNo_PayrollEmployee; "National ID")
            {
            }
            column(BankAccNo; "Bank Account No.")
            {
            }
            column(PayslipMessage_PayrollEmployee; "Reason For Pay Suspension")
            {
            }
            column(PINNo; "KRA Number")
            {
            }
            column(NSSFNo; "NSSF Number")
            {
            }
            column(SHIFNo; "SHIF Number")
            {
            }
            
            column(Department; "Global Dimension 2 Code")
            {
            }
            column(Period_To_Retirement;PeriodToRetirement)
            {

            }
            column(Designation;Designation)
            {
            }
            column(Grade;Grade)
            {
            }
            column(Pointer;Pointer)
            {
            }
            trigger OnAfterGetRecord()
            begin
                strEmpName := '[' + "No." + '] ' + FullName();
                AgeTxt := '';
                HumanResSetup.Get();
                AgeTxt := HRDates.DetermineAge("Birth Date", PayPeriod);
                if Disabled then
                PeriodToRetirement :=  HRDates.DetermineAge(PayPeriod, CalcDate(HumanResSetup."PWD Retirement Age", "Birth Date"))
                else
                PeriodToRetirement := HRDates.DetermineAge(PayPeriod, CalcDate(HumanResSetup."Retirement Age", "Birth Date"));
            end;
           }
            dataitem("prPeriod Transactions."; "Payroll Period Transaction")
            {
                DataItemLinkReference = "Payroll Salary Card";
                DataItemLink = "Employee Code" = FIELD("Employee Code"), "Payroll Period" = FIELD("Period Filter");
                DataItemTableView =sorting("Group Order","Sub Group Order") ORDER(Ascending);
                column(TCode; "Transaction Code")
                {
                }
                column(TName; "Transaction Name")
                {
                }
                column(Group_Text;"Group Text")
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
                var
                PayrollTransactionCode: Record "Payroll Transaction Code";
                begin
                    if PayrollTransactionCode.Get("Transaction Code") then begin
                      if PayrollTransactionCode."Balance Type" = PayrollTransactionCode."Balance Type"::None then 
                        Balance := 0
                    end
                    else
                        Balance := 0;
                    MedicalBalance := 0;

                end;

                trigger OnPreDataItem()
                begin
                    
                   SetRange("Payroll Period", PayPeriod);
                end;
            }
            dataitem("Payroll Employer Transaction";"Payroll Employer Transaction")
            {
                DataItemLinkReference = "Payroll Salary Card";
                DataItemLink = "Employee Code" = FIELD("Employee Code"), "Payroll Period" = FIELD("Period Filter");
                DataItemTableView = sorting("Employee Code", "Transaction Code", "Payroll Period") ORDER(Ascending);
                column(TCodeEmployer; "Transaction Code")
                {
                }
                column(TNameEmployer; "Transaction Name")
                {
                }
              
                column(TBalancesEmployer; Balance)
                {
                }
               
                column(AmountEmployer; Amount)
                {
                }
                trigger OnPreDataItem()
                begin
                   SetRange("Payroll Period", PayPeriod);
                end;
                
            }
            trigger OnAfterGetRecord()
            begin
                PayrollCalender.Reset();
                    PayrollCalender.SetRange(PayrollCalender."Start Date", currentPeriod);
                    if PayrollCalender.FindLast then begin
                        PeriodName := PayrollCalender."Period Name";
                    end;
            end;
            trigger OnPreDataItem()
            begin
                currentPeriod :=PayPeriod;
            end;
        }
    }
    requestpage
    {
        SaveValues = true;
        layout
        {
            area(Content)
            {
                field(PayPeriod; PayPeriod)
                {
                    Caption = 'Payroll Period';
                    TableRelation = "Payroll Periods";
                    ApplicationArea = All;
                    ToolTip = 'Select the Payroll Period to be used for the Payslip.';
                }
            }
        }
    }
    trigger OnPreReport()
    begin
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
        currentPeriod := PayPeriod;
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
        MedicalBalance: Decimal;
        RetirementAge: DateFormula;
        PayslipMessage: Text;
        LeaveBalance: Decimal;
        GenSetUp: Record "Human Resources Setup";
        TotalDeductions: Decimal;
        bal2: Decimal;
        prPeriodTrans: Record "Payroll Period Transaction";
        HREmployees: Record Employee;
        AgeTxt: Text;
        Dates: Codeunit "HR Dates";
        currentPeriod: Date;
        PayPeriod:Date;
         ResponsibilityCenter: Record "Responsibility Center";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        strEmpName: Text;
        HRDates: Codeunit "HR Dates";
        PeriodToRetirement:Text;
        HumanResSetup: Record "Human Resources Setup";
        trigger OnInitReport()
        var
        PayrollPeriods: Record "Payroll Periods";
        begin
            PayrollPeriods.Reset();
            PayrollPeriods.SetCurrentKey("Start Date");
            PayrollPeriods.SetRange(Closed, false);
            if PayrollPeriods.FindFirst() then 
                PayPeriod := PayrollPeriods."Start Date";
        end;
}

