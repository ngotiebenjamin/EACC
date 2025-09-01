report 52203641 "Per Item Detailed"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './ssrs/Per Item Detailed.rdl';

    dataset
    {
        dataitem(Employee; Employee)
        {
            RequestFilterFields = "Type of Employee";
            column(CompanyPicture; CompanyInformation.Picture)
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
            column(No_; "No.")
            {
            }
            column(FullName; FullName)
            {
            }
            column(KRA_Number; "KRA Number")
            {
            }
            column(National_ID; "National ID")
            {
            }
            column(NHIF_No_; "NHIF No.")
            {
            }
            column(NSSF_Number; "NSSF Number")
            {
            }
            column(Bank_Account_No_; "Bank Account No.")
            {
            }
            dataitem("Payroll Period Transaction"; "Payroll Period Transaction")
            {
                DataItemLink = "Employee Code" = field("No.");
                column(Amount; Amount)
                {
                }
                column(Employee_Code; "Employee Code")
                {
                }
                dataitem("Payroll Transaction Code"; "Payroll Transaction Code")
                {
                    DataItemLink = "Transaction Code" = field("Transaction Code");
                    column(Transaction_Code; "Transaction Code")
                    {
                    }
                    column(Transaction_Name; "Transaction Name")
                    {
                    }
                }
            }
        }
    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                field(PayrollPeriod; PayrollPeriod)
                {
                    Caption = 'Payroll Period';
                    TableRelation = "Payroll Periods";
                    ApplicationArea = all;
                }
            }
        }

        actions
        {
            area(processing)
            {
                action(LayoutName)
                {

                }
            }
        }
    }

    trigger OnPreReport()
    begin
        if PayrollPeriod = 0D then Error('Please Specify the payroll period');
        PeriodName := Format(PayrollPeriod, 0, '<Month Text>') + ' ' + Format(Date2DMY(PayrollPeriod, 3));

        // if CompanyInformation.get() then begin
        //     CompanyInformation.CalcFields(Picture);
        //     UserSetup.Get(UserId);
        //     FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInformation, CompanyAddr);
        // end;
    end;

    trigger OnInitReport()
    begin
        PayrollPeriods.Reset();
        PayrollPeriods.SetCurrentKey("Start Date");
        PayrollPeriods.SetRange(Closed, false);
        if PayrollPeriods.FindFirst() then
            PayrollPeriod := PayrollPeriods."Start Date";
    end;

    var
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
        ResponsibilityCenter: Record "Responsibility Center";
        PayrollPeriod: Date;
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        CompanyInformation: Record "Company Information";
        PeriodName: Text;
        PayrollPeriods: Record "Payroll Periods";
}