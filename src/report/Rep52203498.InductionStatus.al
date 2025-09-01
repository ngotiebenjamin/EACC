report 52203498 "Induction Status"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Induction Status.rdlc';

    dataset
    {
        dataitem("Employee Induction Header"; "Employee Induction Header")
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
            column(No_EmployeeInductionHeader; "Employee Induction Header".No)
            {
            }
            column(EmployeeNo_EmployeeInductionHeader; "Employee Induction Header"."Employee No")
            {
            }
            column(EmployeeName_EmployeeInductionHeader; "Employee Induction Header"."Employee Name")
            {
            }
            column(GlobalDimension1Code_EmployeeInductionHeader; "Employee Induction Header"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_EmployeeInductionHeader; "Employee Induction Header"."Global Dimension 2 Code")
            {
            }
            column(GlobalDimension3Code_EmployeeInductionHeader; "Employee Induction Header"."Global Dimension 3 Code")
            {
            }
            column(CreatedBy_EmployeeInductionHeader; "Employee Induction Header"."Created By")
            {
            }
            column(CreatedOn_EmployeeInductionHeader; "Employee Induction Header"."Created On")
            {
            }
            column(NoSeries_EmployeeInductionHeader; "Employee Induction Header"."No. Series")
            {
            }
            column(Status_EmployeeInductionHeader; "Employee Induction Header".Status)
            {
            }
            column(CEOComments_EmployeeInductionHeader; "Employee Induction Header"."CEO Comments")
            {
            }
            column(HOOComments_EmployeeInductionHeader; "Employee Induction Header"."HOO  Comments")
            {
            }
            column(HOFComments_EmployeeInductionHeader; "Employee Induction Header"."HOF Comments")
            {
            }
            column(InductionPeriod_EmployeeInductionHeader; "Employee Induction Header"."Induction Period")
            {
            }
            column(ActionSection_EmployeeInductionHeader; "Employee Induction Header"."Action Section")
            {
            }
            column(ActionID_EmployeeInductionHeader; "Employee Induction Header"."Action ID")
            {
            }
            column(ActionName_EmployeeInductionHeader; "Employee Induction Header"."Action Name")
            {
            }
            column(Nature_EmployeeInductionHeader; "Employee Induction Header".Nature)
            {
            }
            column(ApprovalStatus_EmployeeInductionHeader; "Employee Induction Header"."Approval Status")
            {
            }
            column(OverallStatus_EmployeeInductionHeader; "Employee Induction Header"."Overall Status")
            {
            }
            column(HrOverrallComments_EmployeeInductionHeader; "Employee Induction Header"."Hr Overrall Comments")
            {
            }
            column(EmployeeOverallComment_EmployeeInductionHeader; "Employee Induction Header"."Employee Overall Comment")
            {
            }
            column(OverallScore_EmployeeInductionHeader; "Employee Induction Header"."Overall Score")
            {
            }
            column(CEOEmpNo_EmployeeInductionHeader; "Employee Induction Header"."CEO Emp No")
            {
            }
            column(HFOEmpNo_EmployeeInductionHeader; "Employee Induction Header"."HFO Emp No")
            {
            }
            column(HOOEmpNo_EmployeeInductionHeader; "Employee Induction Header"."HOO Emp No")
            {
            }
            dataitem(Employee; Employee)
            {
                DataItemLink = "No." = FIELD("Employee No");
                column(GlobalDimension1Code_Employee; Employee."Global Dimension 1 Code")
                {
                }
                column(GlobalDimension2Code_Employee; Employee."Global Dimension 2 Code")
                {
                }
                column(DepartmentName_Employee; Employee."Department Name")
                {
                }
                column(JobDescription_Employee; Employee."Job Description")
                {
                }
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
        PeriodYear: Integer;
        GratuityAmount: Decimal;
        PayrollPeriods: Record "Payroll Periods";
        PayrollPeriodTransaction: Record "Payroll Period Transaction";
}

