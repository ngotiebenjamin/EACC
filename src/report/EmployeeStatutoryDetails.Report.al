report 52203476 "Employee Statutory Details"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employee Statutory Details.rdlc';

    dataset
    {
        dataitem(Employee; Employee)
        {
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
            column(FullName_Employee; Employee."Full Name")
            {
            }
            column(No_Employee; Employee."No.")
            {
            }
            column(NationalID_Employee; Employee."National ID")
            {
            }
            column(SHIFNumber_Employee; Employee."SHIF Number")
            {
            }
            column(NSSFNumber_Employee; Employee."NSSF Number")
            {
            }
            column(KRANumber_Employee; Employee."KRA Number")
            {
            }
            column(BankBranchNo_Employee; Employee."Bank Branch No.")
            {
            }
            column(BankAccountNo_Employee; Employee."Bank Account No.")
            {
            }
            column(BranchName_Employee; Employee."Branch Name")
            {
            }
            column(BankCode_Employee; Employee."Bank Code")
            {
            }
            column(BankName_Employee; Employee."Bank Name")
            {
            }
            column(DepartmentName_Employee; Employee."Department Name")
            {
            }

            trigger OnAfterGetRecord()
            begin
                if (Employee."Bank Branch No." <> '') and (Employee."Bank Code" <> '') then begin
                    if KenyaBankBranches.Get(Employee."Bank Code", Employee."Bank Branch No.") then begin
                        Employee."Branch Name" := KenyaBankBranches."Branch Name";
                        Employee.Modify;
                    end;
                end;
            end;

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
            end;
        }
    }

    requestpage
    {

        layout
        {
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
        KenyaBankCodes: Record "Kenya Bank Codes";
        KenyaBankBranches: Record "Kenya Bank Branches";
}

