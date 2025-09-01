report 52203626 "Allowance Payment Schedule"
{
    Caption = 'Allowance Payment Schedule';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    RDLCLayout = './ssrs/AllowancePaymentSchedule.rdl';
    UseRequestPage = true;
    PreviewMode = PrintLayout;
    dataset
    {
        dataitem("Request Header"; "Request Header")
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "No.";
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
            column(No_; "No.")
            {

            }
            column(Purpose; Purpose)
            {
            }
            column(PayrollPeriod; "Payroll Period")
            {

            }

            dataitem(CasualPayrollEntries; "Casual Payroll Entries")
            {
                DataItemLink = "Request No." = field("No.");
                DataItemTableView = sorting("Request No.", "Employee No.", "Group Order", "Sub group Order");
                DataItemLinkReference = "Request Header";

                column(EmployeeNo; "Employee No.")
                {
                }
                column(EmployeeName; "Employee Name")
                {
                }
                column(GroupOrder; "Group Order")
                {
                }
                column(GroupText; "Group Text")
                {
                }

                column(RequestNo; "Request No.")
                {
                }
                column(SubgroupOrder; "Sub group Order")
                {
                }
                column(Amount; ActualAmount)
                {
                }
                column(TransactionCode; "Transaction Code")
                {
                }
                column(TransactionName; "Transaction Name")
                {
                }
                column(NoDaysWorked; NoDaysWorked)
                {

                }
                column(KRAPIN; KRAPIN)
                {
                }
                column(NationalID; NationalID)
                {
                }
                column(AccountNo; AccountNo)
                {
                }
                column(BankBranch; BankBranch)
                {
                }
                trigger OnAfterGetRecord()
                var
                begin
                    Clear(ActualAmount);
                    Clear(KRAPIN);
                    Clear(NationalID);
                    Clear(BankBranch);
                    Clear(AccountNo);
                    EmployeeRec.Reset();
                    if EmployeeRec.Get("Employee No.") then begin
                        EmployeeRec.CalcFields("Bank Name");
                        KRAPIN := EmployeeRec."KRA Number";
                        NationalID := EmployeeRec."National ID";
                        AccountNo := EmployeeRec."Bank Account No.";
                        BankBranch := EmployeeRec."Bank Name" + ',' + EmployeeRec."Branch Name";
                    end;
                    NoDaysWorked := 0;
                    RequestLines.Reset();
                    RequestLines.SetCurrentKey("No Days");
                    RequestLines.SetAscending("No Days", false);
                    RequestLines.SetRange("Request No", "Request Header"."No.");
                    RequestLines.SetRange("Employee No", "Employee No.");
                    if RequestLines.FindFirst() then
                        NoDaysWorked := RequestLines."No Days";

                    Rates.Reset();
                    Rates.SetRange("Transaction Code", "Transaction Code");
                    if Rates.FindFirst() then
                        ActualAmount := Rates."Daily Rate"
                    else
                        ActualAmount := Amount;
                end;
            }
            trigger OnAfterGetRecord()
            begin
                PeriodName := Format("Payroll Period", 0, '<Month Text>') + ' ' + Format(Date2DMY("Payroll Period", 3));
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

    }
    trigger OnPreReport()
    begin
        //if PayrollPeriod = 0D then Error('Please Specify the payroll period');
        //PeriodName := Format(PayrollPeriod, 0, '<Month Text>') + ' ' + Format(Date2DMY(PayrollPeriod, 3));
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
    end;

    var
        ActualAmount: Decimal;
        Rates: Record "Per Diem Rates";
        KRAPIN, NationalID, BankBranch, AccountNo : Text;
        EmployeeRec: Record Employee;
        CompanyInfo: Record "Company Information";
        ResponsibilityCenter: Record "Responsibility Center";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
        PeriodName: Text[30];
        PayrollPeriod: Date;
        NoDaysWorked: Integer;
        RequestLines: Record "Request Lines";
}
