report 52203624 "New Payslip Portal"
{
    Caption = 'Payslip';
     UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    RDLCLayout = './ssrs/NewPayslipPortal.rdl';
    UseRequestPage = true;
    PreviewMode = PrintLayout;
    WordMergeDataItem = Employee;

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = SORTING("No.");
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.";

            // Company Information
            column(CompanyName; CompanyInfo.Name)
            {
            }
            column(CompanyAddress; CompanyInfo.Address)
            {
            }
            column(CompanyCity; CompanyInfo.City)
            {
            }
            column(CompanyPhoneNo; CompanyInfo."Phone No.")
            {
            }
            column(CompanyPicture; CompanyInfo.Picture)
            {
            }

            // Period Information
            column(PeriodName; PeriodName)
            {
            }
            column(PayrollPeriod; PayrollPeriod)
            {
            }

            // Personal Information
            column(EmployeeNo; Employee."No.")
            {
            }
            column(StaffName; Employee.FullName())
            {
            }
            column(Department; DepartmentName)
            {
            }
            column(Position; Employee."Job Description")
            {
            }
            column(Grade; Employee.Grade)
            {
            }
            column(DepartmentLabel;DepartmentLabel)
            {

            }

            // Employment Details
            column(Age; CalculateAge(Employee."Birth Date"))
            {
            }
            column(YearsToRetire; CalculateYearsToRetire(Employee."Birth Date"))
            {
            }
            column(PayPeriod; Format(PayrollPeriod, 0, '<Month Text> <Year4>'))
            {
            }
            column(StaffNo; Employee."No.")
            {
            }

            // Identification
            column(NationalID; Employee."National ID")
            {
            }
            column(NSSFNo; Employee."NSSF Number")
            {
            }
            column(SHIFNo; Employee."SHIF Number")
            {
            }
            column(KRAPINNo; Employee."KRA Number")
            {
            }

            // Bank Details
            column(BankName; Employee."Bank Name")
            {
            }
            column(BankBranch; Employee."Branch Name")
            {
            }
            column(BankAccountNo; Employee."Bank Account No.")
            {
            }
            column(Gross_Pay;"Gross Pay")
            {
            }
            column(Basic_Pay;"Basic Pay")
            {
            }
            column(Net_Pay;"Net Pay")
            {
            }
            column(Regular_Pay;"Regular Pay")
            {
            }
            column(Total_Deduction; "Total Deduction")
            {
            }
            column(LoanBalancesExist; LoanBalancesExist)
            {
            }
            dataitem(Allowances; "Payroll Period Transaction")
            {
                DataItemLink = "Employee Code" = FIELD("No."), "Payroll Period" = FIELD("Pay Period Filter");
                DataItemTableView = SORTING("Employee Code", "Group Order", "Sub Group Order") WHERE("Group Text"=filter('ALLOWANCE'));

                column(AllowanceTransactionCode; "Transaction Code")
                {
                }
                column(AllowanceTransactionName; "Transaction Name")
                {
                }
                column(AllowanceAmount; Amount)
                {
                }
                column(AllowanceGroupText; "Group Text")
                {
                }
                column(AllowanceGroupOrder; "Group Order")
                {
                }
            }
            dataitem(Taxcomputations; "Payroll Period Transaction")
            {
                DataItemLink = "Employee Code" = FIELD("No."), "Payroll Period" = FIELD("Pay Period Filter");
                DataItemTableView = SORTING("Employee Code", "Group Order", "Sub Group Order") WHERE("Group Text" = filter('TAX CALCULATIONS'));

                column(TaxComputationTransactionCode; "Transaction Code")
                {
                }
                column(TaxComputationTransactionName; "Transaction Name")
                {
                }
                column(TaxComputationAmount; Amount)
                {
                }
                column(TaxComputationGroupText; "Group Text")
                {
                }
                column(TaxComputationGroupOrder; "Group Order")
                {
                }
            }
            dataitem(Deductions; "Payroll Period Transaction")
            {
                DataItemLink = "Employee Code" = FIELD("No."), "Payroll Period" = FIELD("Pay Period Filter");
                DataItemTableView = SORTING("Employee Code", "Group Order", "Sub Group Order") WHERE("Group Text"=filter('DEDUCTION|STATUTORIES'));

                column(DeductionTransactionCode; "Transaction Code")
                {
                }
                column(DeductionTransactionName; "Transaction Name")
                {
                }
                column(DeductionAmount; Amount)
                {
                }
                column(DeductionGroupText; "Group Text")
                {
                }
                column(DeductionGroupOrder; "Group Order")
                {
                }
            }
            dataitem(employerdeductions;"Payroll Employer Transaction")
            {
                DataItemLink = "Employee Code" = FIELD("No."), "Payroll Period" = FIELD("Pay Period Filter");
                

                column(EmployerDeductionTransactionCode; "Transaction Code")
                {
                }
                column(EmployerDeductionTransactionName; "Transaction Name")
                {
                }
                column(EmployerDeductionAmount; Amount)
                {
                }
                
            }
            dataitem(Balances; "Payroll Period Transaction")
            {
                DataItemLink = "Employee Code" = FIELD("No."), "Payroll Period" = FIELD("Pay Period Filter");
                DataItemTableView = SORTING("Employee Code", "Group Order", "Sub Group Order") WHERE(Balance = filter(<> 0));

                column(BalanceTransactionCode; "Transaction Code")
                {
                }
                column(BalanceTransactionName; "Transaction Name")
                {
                }
                column(BalanceAmount; Balance)
                {
                }
                column(BalanceGroupText; "Group Text")
                {
                }
                column(BalanceGroupOrder; "Group Order")
                {
                }
            }
            trigger OnAfterGetRecord()
            begin
               LoanBalancesExist := false;
               LoanBalance.Reset();
                LoanBalance.SetRange("Employee Code", Employee."No.");
                LoanBalance.SetRange("Payroll Period", PayrollPeriod);
                LoanBalance.SetFilter(Balance,'<>%1', 0);
                if LoanBalance.FindFirst() then begin
                    LoanBalancesExist := true;
                end;

                // Get department name
                  if DimensionValue.Get('DEPARTMENT', Employee."Global Dimension 2 Code") then begin
                    DepartmentName := DimensionValue.Name;
                    DepartmentLabel := 'Department';
                end
                else begin
                    if DimensionValue.Get('DIRECTORATE', Employee."Global Dimension 1 Code") then begin
                        DepartmentName := DimensionValue.Name;
                        DepartmentLabel := 'Directorate';
                end;
                end;

               CalcFields("Gross Pay", "Basic Pay", "Net Pay", "Regular Pay","Total Deduction");   
            end;

            trigger OnPreDataItem()
            begin
                PayrollPeriod := SelectedPeriod;
                if PayrollPeriod = 0D then
                    Error('Please select a payroll period.');
                Employee.SetRange("Pay Period Filter", PayrollPeriod);
                Employee.SetRange("No.", SelectedEmployee);
                CompanyInfo.Get();
                CompanyInfo.CalcFields(Picture);

                if PayrollPeriods.Get(PayrollPeriod) then
                    PeriodName := PayrollPeriods."Period Name"
                else
                    PeriodName := Format(PayrollPeriod, 0, '<Month Text> <Year4>');
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group("Payroll Period")
                {
                    Caption = 'Payroll Period';
                    field(PayrollPeriodField; PayrollPeriod)
                    {
                        ApplicationArea = All;
                        Caption = 'Payroll Period';
                        TableRelation = "Payroll Periods"."Start Date";
                        ToolTip = 'Select the payroll period for which to generate the payslip.';
                    }
                }
            }
        }
    }
    trigger OnInitReport()
    var
    PayrollPeriods: Record "Payroll Periods";
    begin
        //  PayrollPeriods.Reset();
        //     PayrollPeriods.SetCurrentKey("Start Date");
        //     PayrollPeriods.SetRange(Closed, false);
        //     if PayrollPeriods.FindFirst() then 
        //         PayrollPeriod := PayrollPeriods."Start Date";
    end;
    trigger OnPreReport()
    begin
        
    end;

    var
        CompanyInfo: Record "Company Information";
        PayrollPeriods: Record "Payroll Periods";
        DimensionValue: Record "Dimension Value";
        
        PayrollPeriod: Date;
        PeriodName: Text[50];
        DepartmentName: Text[100];
        LoanBalancesExist:Boolean;
        LoanBalance: Record "Payroll Period Transaction";
        SelectedPeriod: Date;
        SelectedEmployee: Code[20];
        DepartmentLabel: Text[100];
        
       
        
    local procedure CalculateAge(BirthDate: Date): Integer
    begin
        if BirthDate = 0D then
            exit(0);
        
        exit(Date2DMY(Today, 3) - Date2DMY(BirthDate, 3));
    end;

    local procedure CalculateYearsToRetire(BirthDate: Date): Integer
    var
        Age: Integer;
        RetirementAge: Integer;
    begin
        RetirementAge := 60; // Standard retirement age in Kenya
        Age := CalculateAge(BirthDate);
        
        if Age >= RetirementAge then
            exit(0)
        else
            exit(RetirementAge - Age);
    end;
    procedure InitPeriod(PayrollPeriod: Date; EmployeeNoVar: Code[20])
    begin
        SelectedPeriod := PayrollPeriod;
        SelectedEmployee := EmployeeNoVar;
    end;
}
