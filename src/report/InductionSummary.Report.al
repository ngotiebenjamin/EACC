report 52203499 "Induction Summary"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Induction Summary.rdlc';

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
            column(HrOverrallComments_EmployeeInductionHeader; "Employee Induction Header"."Hr Overrall Comments")
            {
            }
            column(EmployeeOverallComment_EmployeeInductionHeader; "Employee Induction Header"."Employee Overall Comment")
            {
            }
            dataitem("Employee Induction Overall"; "Employee Induction Overall")
            {
                DataItemLink = "Induction No" = FIELD(No);
                column(ExpectedStartDate_EmployeeInductionOverall; "Employee Induction Overall"."Expected Start Date")
                {
                }
                column(ExpectedEndDate_EmployeeInductionOverall; "Employee Induction Overall"."Expected End Date")
                {
                }
                column(ExpectedStartTime_EmployeeInductionOverall; "Employee Induction Overall"."Expected Start Time")
                {
                }
                column(ExpectedEndTime_EmployeeInductionOverall; "Employee Induction Overall"."Expected End Time")
                {
                }
                column(Attended_EmployeeInductionOverall; "Employee Induction Overall".Attended)
                {
                }
                column(ReasonforFailure_EmployeeInductionOverall; "Employee Induction Overall"."Reason for Failure")
                {
                }
                column(InductorComments_EmployeeInductionOverall; "Employee Induction Overall"."Inductor Comments")
                {
                }
                column(Section_EmployeeInductionOverall; "Employee Induction Overall".Section)
                {
                }
                column(LineNo_EmployeeInductionOverall; "Employee Induction Overall"."Line No")
                {
                }
                dataitem("Employee Induction Lines"; "Employee Induction Lines")
                {
                    DataItemLink = "Induction No" = FIELD("Induction No");
                    column(InductionItem_EmployeeInductionLines; "Employee Induction Lines"."Induction Item")
                    {
                    }
                    column(OverallLineNo_EmployeeInductionLines; "Employee Induction Lines"."Overall Line No")
                    {
                    }
                }
            }
            dataitem("Employee Induction Questions"; "Employee Induction Questions")
            {
                DataItemLink = "Induction No" = FIELD(No);
                column(Question_EmployeeInductionQuestions; "Employee Induction Questions".Question)
                {
                }
                column(Answer_EmployeeInductionQuestions; "Employee Induction Questions".Answer)
                {
                }
                column(QuestionLineNo_EmployeeInductionQuestions; "Employee Induction Questions"."Question Line No")
                {
                }
                column(AnswerLineNo_EmployeeInductionQuestions; "Employee Induction Questions"."Answer Line No")
                {
                }
                column(PreferredAnswer_EmployeeInductionQuestions; "Employee Induction Questions"."Preferred Answer")
                {
                }
                column(Mark_EmployeeInductionQuestions; "Employee Induction Questions".Mark)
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

