report 52203489 "Grant Payroll Report"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Grant Payroll Report.rdlc';

    dataset
    {
        dataitem("Employee Donors"; "Employee Donors")
        {
            DataItemTableView = WHERE(Percentage = FILTER(> 0));
            column(CompanyName; CompanyInformation.Name)
            {
            }
            column(CompanyPicture; CompanyInformation.Picture)
            {
            }
            column(CompanyAddress; CompanyInformation.Address)
            {
            }
            column(CompanyPhone; CompanyInformation."Phone No.")
            {
            }
            column(CompanyLocation; CompanyInformation.Location)
            {
            }
            column(CompanyEmail; CompanyInformation."E-Mail")
            {
            }
            column(CompanyWebsite; CompanyInformation."E-Mail")
            {
            }
            column(CompanyPostCode; CompanyInformation."Post Code")
            {
            }
            column(GratuityAmount; GratuityAmount)
            {
            }
            column(EmployeeNo_EmployeeDonors; "Employee Donors"."Employee No")
            {
            }
            column(DonorCode_EmployeeDonors; "Employee Donors"."Donor Code")
            {
            }
            column(DonorName_EmployeeDonors; "Employee Donors"."Donor Name")
            {
            }
            column(Percentage_EmployeeDonors; "Employee Donors".Percentage)
            {
            }
            column(GrossPay; GrossPay)
            {
            }
            column(NetPay; NetPay)
            {
            }
            column(Grade; Grade)
            {
            }
            column(PayrollType; PayrollType)
            {
            }
            column(EmployerName; EmployerName)
            {
            }
            column(EmployeeName; EmployeeName)
            {
            }
            column(SelectedPeriod; SelectedPeriod)
            {
            }
            column(GrantActivity_EmployeeDonors; "Employee Donors"."Grant Activity")
            {
            }

            trigger OnAfterGetRecord()
            begin
                GrossPay := 0;
                NetPay := 0;
                Grade := '';
                EmployeeName := '';
                PayrollType := '';
                if Employee.Get("Employee Donors"."Employee No") then begin
                    EmployeeName := Employee."Full Name";
                    Grade := Employee."Payroll Scale";
                    PayrollType := Employee."Global Dimension 6 Code";
                end;
                if not (Employee."Employee Status" in [Employee."Employee Status"::Active, Employee."Employee Status"::"Pending Final Payment"]) then
                    CurrReport.Skip;

                if (SelectedPeriod > "Employee Donors"."Grant Start Date") and (SelectedPeriod < "Employee Donors"."Grant End Date") then begin
                    PayrollPeriodTransaction.Reset();
                    PayrollPeriodTransaction.SetRange("Payroll Period", SelectedPeriod);
                    PayrollPeriodTransaction.SetRange("Employee Code", "Employee Donors"."Employee No");
                    if PayrollPeriodTransaction.FindSet then begin
                        repeat
                            if PayrollPeriodTransaction."Transaction Code" = 'GPAY' then GrossPay := (PayrollPeriodTransaction.Amount * ("Employee Donors".Percentage / 100));
                            if PayrollPeriodTransaction."Transaction Code" = 'NPAY' then NetPay := (PayrollPeriodTransaction.Amount * ("Employee Donors".Percentage / 100));
                        until PayrollPeriodTransaction.Next = 0;
                    end;
                end
                else
                    CurrReport.Skip;

            end;

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
                if SelectedPeriod = 0D then
                    Error('Specify the period');
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Payroll period"; SelectedPeriod)
                {
                    TableRelation = "Payroll Periods"."Start Date";
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        CompanyInformation: Record "Company Information";
        PeriodYear: Integer;
        GratuityAmount: Decimal;
        PayrollPeriods: Record "Payroll Periods";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
        IsBetweenDates: Boolean;
        Grade: Code[10];
        SelectedPeriod: Date;
        GrossPay: Decimal;
        NetPay: Decimal;
        PayrollType: Code[50];
        EmployerName: Text;
        EmployeeName: Text;
        Employee: Record Employee;
}

