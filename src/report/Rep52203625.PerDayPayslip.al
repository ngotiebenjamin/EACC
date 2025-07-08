report 52203625 "Per Day Payslip"
{
    Caption = 'Per Day Payslip';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    RDLCLayout = './ssrs/PerDayPayslip.rdl';
    UseRequestPage = true;
    PreviewMode = PrintLayout;
    WordMergeDataItem = Employee;

    dataset
    {
        dataitem(Employee; Employee)
        {
            DataItemTableView = SORTING("No.");
           // PrintOnlyIfDetail = true;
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
            column(DepartmentLabel; DepartmentLabel)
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

            // Calculated Totals
            column(GrossPay; GrossPay)
            {
            }
            column(BasicPay; BasicPay)
            {
            }
            column(NetPay; NetPay)
            {
            }
            column(TotalDeduction; TotalDeduction)
            {
            }

            dataitem(Allowances; "Casual Payroll Entries")
            {
                DataItemLink = "Employee No." = FIELD("No."), "Payroll Period" = FIELD("Pay Period Filter");
                DataItemTableView = SORTING("Request No.", "Employee No.", "Transaction Code") WHERE("Group Text" = filter('ALLOWANCE'));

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

            dataitem(Taxcomputations; "Casual Payroll Entries")
            {
                DataItemLink = "Employee No." = FIELD("No."), "Payroll Period" = FIELD("Pay Period Filter");
                DataItemTableView = SORTING("Request No.", "Employee No.", "Transaction Code") WHERE("Group Text" = filter('TAX CALCULATION'));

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

            dataitem(Deductions; "Casual Payroll Entries")
            {
                DataItemLink = "Employee No." = FIELD("No."), "Payroll Period" = FIELD("Pay Period Filter");
                DataItemTableView = SORTING("Request No.", "Employee No.", "Transaction Code") WHERE("Group Text" = filter('DEDUCTION|STATUTORIES'), "Transaction Code" = filter(<> 'TOT-DED'));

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
            dataitem(EmployerDeductions;"Casual Payroll Entries")
            {
                DataItemLink = "Employee No." = FIELD("No."), "Payroll Period" = FIELD("Pay Period Filter");
                DataItemTableView = SORTING("Request No.", "Employee No.", "Transaction Code") WHERE("Group Text" = filter('EMPLOYER DEDUCTIONS'));

                column(EmployerDeductionTransactionCode; "Transaction Code")
                {
                }
                column(EmployerDeductionTransactionName; "Transaction Name")
                {
                }
                column(EmployerDeductionAmount; Amount)
                {
                }
                column(EmployerDeductionGroupText; "Group Text")
                {
                }
                column(EmployerDeductionGroupOrder; "Group Order")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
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

                // Calculate totals from casual payroll entries
                CalculateEmployeeTotals();
            end;

            trigger OnPreDataItem()
            begin
                if PayrollPeriod = 0D then
                    Error('Please select a payroll period.');
                Employee.SetRange("Pay Period Filter", PayrollPeriod);

                CompanyInfo.Get();
                CompanyInfo.CalcFields(Picture);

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
                        TableRelation = "Payroll Periods";
                        ApplicationArea = All;
                        Caption = 'Payroll Period';
                        ToolTip = 'Select the payroll period for which to generate the casual payslip.';
                    }
                }
            }
        }
    }

    trigger OnInitReport()
    begin
         if NewPayrollPeriod <> 0D then
            PayrollPeriod := NewPayrollPeriod
    end;
    trigger OnPreReport()
    begin
        if NewPayrollPeriod <> 0D then
            PayrollPeriod := NewPayrollPeriod
    end;

    var
        CompanyInfo: Record "Company Information";
        DimensionValue: Record "Dimension Value";

        PayrollPeriod: Date;
        PeriodName: Text[50];
        DepartmentName: Text[100];
        DepartmentLabel: Text[100];

        // Calculated totals
        GrossPay: Decimal;
        BasicPay: Decimal;
        NetPay: Decimal;
        TotalDeduction: Decimal;
        NewPayrollPeriod: Date;

    local procedure CalculateEmployeeTotals()
    var
        CasualPayrollEntry: Record "Casual Payroll Entries";
    begin
        GrossPay := 0;
        BasicPay := 0;
        NetPay := 0;
        TotalDeduction := 0;

        // Calculate allowances (including basic pay)
        CasualPayrollEntry.Reset();
        CasualPayrollEntry.SetRange("Employee No.", Employee."No.");
        CasualPayrollEntry.SetRange("Payroll Period", PayrollPeriod);
        CasualPayrollEntry.SetFilter("Group Text", 'ALLOWANCE');
        if CasualPayrollEntry.FindSet() then
            repeat
                GrossPay += CasualPayrollEntry.Amount;
                if CasualPayrollEntry."Transaction Code" = 'BASIC' then
                    BasicPay := CasualPayrollEntry.Amount;
            until CasualPayrollEntry.Next() = 0;

        // Calculate deductions
        CasualPayrollEntry.Reset();
        CasualPayrollEntry.SetRange("Employee No.", Employee."No.");
        CasualPayrollEntry.SetRange("Payroll Period", PayrollPeriod);
        CasualPayrollEntry.SetFilter("Group Text", 'DEDUCTION|STATUTORIES');
        if CasualPayrollEntry.FindSet() then
            repeat
                TotalDeduction += CasualPayrollEntry.Amount;
            until CasualPayrollEntry.Next() = 0;

        // Calculate net pay
        NetPay := GrossPay - TotalDeduction;
        NetPay := Round(NetPay, 1, '>'); // Ensure rounding to 2 decimal places
    end;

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

    Procedure InitPayslip(var PayrollPeriod: Date)
    begin
        NewPayrollPeriod:= PayrollPeriod;
    end;
}