report 52203559 "Payroll Summary II"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Payroll Summary II.rdlc';

    dataset
    {
        dataitem("Payroll Periods"; "Payroll Periods")
        {
            RequestFilterFields = "Start Date";
            column(CompanyName; CompanyInformation.Name)
            {
            }
            column(CompanyAddress; CompanyInformation.Address)
            {
            }
            column(CompanyCity; CompanyInformation.City)
            {
            }
            column(CompanyPhoneNo; CompanyInformation."Phone No.")
            {
            }
            column(CompanyPicture; CompanyInformation.Picture)
            {
            }
            column(CompanyPostCode; CompanyInformation."Post Code")
            {
            }
            column(CompanyFaxNo; CompanyInformation."Fax No.")
            {
            }
            column(CompanyWedAddress; CompanyInformation."E-Mail")
            {
            }
            column(CompanyPhoneNo2; CompanyInformation."Phone No. 2")
            {
            }
            column(CompanyCounty; CompanyInformation.County)
            {
            }
            column(CompanyEmail; CompanyInformation."E-Mail")
            {
            }
            column(PeriodName_PayrollPeriods; "Payroll Periods"."Period Name")
            {
            }
            column(StartDate_PayrollPeriods; "Payroll Periods"."Start Date")
            {
            }
            column(EndDate_PayrollPeriods; "Payroll Periods"."End Date")
            {
            }
            column(CreatedBy_PayrollPeriods; "Payroll Periods"."Created By")
            {
            }
            column(CreatedOn_PayrollPeriods; "Payroll Periods"."Created On")
            {
            }
            column(ClosedBy_PayrollPeriods; "Payroll Periods"."Closed By")
            {
            }
            column(ClosedOn_PayrollPeriods; "Payroll Periods"."Closed On")
            {
            }
            column(Closed_PayrollPeriods; "Payroll Periods".Closed)
            {
            }
            dataitem("Payroll Period Transaction"; "Payroll Period Transaction")
            {
                DataItemLink = "Period Year" = FIELD("Start Date");
                column(EmployeeCode_PayrollPeriodTransaction; "Payroll Period Transaction"."Employee Code")
                {
                }
                column(TransactionCode_PayrollPeriodTransaction; "Payroll Period Transaction"."Transaction Code")
                {
                }
                column(GroupText_PayrollPeriodTransaction; "Payroll Period Transaction"."Group Text")
                {
                }
                column(TransactionName_PayrollPeriodTransaction; "Payroll Period Transaction"."Transaction Name")
                {
                }
                column(Amount_PayrollPeriodTransaction; "Payroll Period Transaction".Amount)
                {
                }
                column(Balance_PayrollPeriodTransaction; "Payroll Period Transaction".Balance)
                {
                }
                column(OriginalAmount_PayrollPeriodTransaction; "Payroll Period Transaction"."Original Amount")
                {
                }
                column(GroupOrder_PayrollPeriodTransaction; "Payroll Period Transaction"."Group Order")
                {
                }
                column(SubGroupOrder_PayrollPeriodTransaction; "Payroll Period Transaction"."Sub Group Order")
                {
                }
                column(PeriodFilter_PayrollPeriodTransaction; "Payroll Period Transaction"."Period Month")
                {
                }
                column(PayrollPeriod_PayrollPeriodTransaction; "Payroll Period Transaction"."Period Year")
                {
                }
                column(JournalAccountCode_PayrollPeriodTransaction; "Payroll Period Transaction"."Period Filter")
                {
                }
                column(JournalAccountType_PayrollPeriodTransaction; "Payroll Period Transaction"."Payroll Period")
                {
                }
                column(PostAs_PayrollPeriodTransaction; "Payroll Period Transaction".Membership)
                {
                }
                column(LoanNumber_PayrollPeriodTransaction; "Payroll Period Transaction"."Reference No")
                {
                }
                column(coopparameters_PayrollPeriodTransaction; "Payroll Period Transaction"."Department Code")
                {
                }
                column(PayrollCode_PayrollPeriodTransaction; "Payroll Period Transaction".Lumpsumitems)
                {
                }
                column(GlobalDimension1Code_PayrollPeriodTransaction; "Payroll Period Transaction".TravelAllowance)
                {
                }
                column(GlobalDimension2Code_PayrollPeriodTransaction; "Payroll Period Transaction"."GL Account")
                {
                }
                column(TransactionType_PayrollPeriodTransaction; "Payroll Period Transaction"."Company Deduction")
                {
                }
                column(PostingGroup_PayrollPeriodTransaction; "Payroll Period Transaction"."Emp Amount")
                {
                }
                column(StaffName_PayrollPeriodTransaction; "Payroll Period Transaction"."Emp Balance")
                {
                }
                column(PostToJournal_PayrollPeriodTransaction; "Payroll Period Transaction"."Journal Account Code")
                {
                }
                column(ShowinPayslip_PayrollPeriodTransaction; "Payroll Period Transaction"."Journal Account Type")
                {
                }
                column(ShowinSummaryReport_PayrollPeriodTransaction; "Payroll Period Transaction"."Post As")
                {
                }
                column(PayslipCategory_PayrollPeriodTransaction; "Payroll Period Transaction"."Loan Number")
                {
                }
                column(PayrollSummaryCategory_PayrollPeriodTransaction; "Payroll Period Transaction"."coop parameters")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    EmpName := '';
                    if EmployeesHR.Get("Payroll Period Transaction"."Employee Code") then
                        EmpName := EmployeesHR."First Name" + ' ' + EmployeesHR."Middle Name" + ' ' + EmployeesHR."Last Name";
                end;
            }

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
        EmployeesHR: Record Employee;
        EmpName: Text;
}

