report 52203614 "Less than a third"
{
    Caption = 'Less than a third';
    RDLCLayout = './ssrs/LessThanAThird.rdl';
    dataset
    {
        dataitem(Employee;Employee)
        {
            RequestFilterFields = "Pay Period Filter";
            column(No_;"No.")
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
            column(FullName;FullName)
            {
            }
            column(Pay_Period_Filter;"Pay Period Filter")
            {
            }
            column(Department_Name;"Department Name")
            {
            }
            column(Basic_Pay;"Basic Pay")
            {
            }
            column(Gross_Pay;"Gross Pay")
            {
            }
            column(Net_Pay;"Net Pay")
            {
            }
            column(Showdetails;Showdetails)
            {
            }
            column(Difference; Difference)
            {
            }
            column(Athird; Athird)
            {
            }
            column(SNo;SNo)
            {

            }
        dataitem(PayrollPeriodTransaction; "Payroll Period Transaction")
        {
            DataItemLink = "Payroll Period" = field("Pay Period Filter"),
                          "Employee Code" = field("No.");
            DataItemTableView = where("Transaction Type" =const(Deduction));
            DataItemLinkReference = Employee;
            column(Department; Department)
            {
            }
            column(DepartmentCode; "Department Code")
            {
            }
            column(EmployeeCode; "Employee Code")
            {
            }
            column(GroupOrder; "Group Order")
            {
            }
            column(GroupText; "Group Text")
            {
            }
            column(StaffName; "Staff Name")
            {
            }
            column(TransactionCode; "Transaction Code")
            {
            }
            column(TransactionName; "Transaction Name")
            {
            }
            column(TransactionType; "Transaction Type")
            {
            }
            column(Amount; Amount)
            {
            }
            trigger OnAfterGetRecord()
            begin
                if not PayrollTransactionCode.Get("Transaction Code") then
                    CurrReport.Skip();
            end;
        }
        trigger OnAfterGetRecord()
        begin

            CalcFields("Gross Pay", "Net Pay", "Basic Pay");
            if "Basic Pay" = 0 then begin
                CurrReport.Skip();
            end;
            Athird :=(1/3)*"Basic Pay";
            if "Net Pay" < Athird then begin
                Difference := Athird - "Net Pay";
                SNo := SNo + 1;
            end
            else begin
                Difference := 0;
                CurrReport.Skip();
            end;
        end;
    }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                field(Showdetails;Showdetails)
                {
                    ApplicationArea = All;
                    Caption = 'Show Details';
                    ToolTip = 'Select to show details of the deductions.';
                }
            }
        }
       
    }
       var
        ResponsibilityCenter: Record "Responsibility Center";
        CompanyInfo: Record "Company Information";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
        PayrollTransactionCode: Record "Payroll Transaction Code";
        Showdetails: Boolean;
        Difference: Decimal;
        Athird: Decimal;
        SNo:Integer;

       trigger OnPreReport()
    begin
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
    end;
}
