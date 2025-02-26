report 52203452 "Employee Eligible For 1 Point"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Employee Eligible For 1 Point.rdlc';

    dataset
    {
        dataitem("Appraisal Header"; "Appraisal Header")
        {
            DataItemTableView = WHERE("EY Appraisal Status" = CONST(Closed), "Is Long Term" = CONST(true), "Eligible for one point" = CONST(true));
            RequestFilterFields = "Calender Code", "MY Appraisal Status", "Employee No", "Level/Grade", Department;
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
            column(EmployeeNo_AppraisalHeader; "Appraisal Header"."Employee No")
            {
            }
            column(EmployeeName_AppraisalHeader; "Appraisal Header"."Employee Name")
            {
            }
            column(Department_AppraisalHeader; "Appraisal Header"."Level/Grade")
            {
            }
            column(AppraisalStartDate_AppraisalHeader; "Appraisal Header"."Job Title")
            {
            }
            column(AppraisalEndDate_AppraisalHeader; "Appraisal Header"."Function/Team")
            {
            }
            column(SupervisorUserID_AppraisalHeader; "Appraisal Header"."Peer 1 Employee No")
            {
            }
            column(AppraisalCalendar_AppraisalHeader; "Appraisal Header".Department)
            {
            }
            column(AppraisalPeriodName_AppraisalHeader; "Appraisal Header"."MY Start Date")
            {
            }
            column(Status_AppraisalHeader; "Appraisal Header"."Employee User Id")
            {
            }
            column(AppraisalStatus_AppraisalHeader; "Appraisal Header"."MY Appraisal Status")
            {
            }
            column(OverviewManager_AppraisalHeader; "Appraisal Header"."Overview Manager")
            {
            }
            column(SupervisorName_AppraisalHeader; "Appraisal Header"."Supervisor Name")
            {
            }
            column(GlobalDimension2Code_AppraisalHeader; "Appraisal Header"."Global Dimension 2 Code")
            {
            }
            column(OverallScore_AppraisalHeader; "Appraisal Header"."Overall Score")
            {
            }
            column(OverviewManagerName_AppraisalHeader; "Appraisal Header"."Overview Manager Name")
            {
            }
            column(AppraisalPeriod_AppraisalHeader; "Appraisal Header"."Appraisal Period")
            {
            }
            dataitem(Employee; Employee)
            {
                DataItemLink = "No." = FIELD("Employee No");
                column(DepartmentName_Employee; Employee."Department Name")
                {
                }
                column(JobDescription_Employee; Employee."Job Description")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin
                RatingForCurrent := 0;
                AppraisalRatings.Reset();
                AppraisalRatings.SetRange("Rating Description", "Appraisal Header"."Overall Score");
                if AppraisalRatings.FindFirst() then
                    Evaluate(RatingForCurrent, AppraisalRatings.Rating);

                if RatingForCurrent < RatingForPassmark then
                    CurrReport.Skip;

                EmployeeRec.Get("Appraisal Header"."Employee No");
                if not (EmployeeRec.Status in [EmployeeRec.Status::Active]) then
                    CurrReport.Skip;

                DisciplinaryCaseHeader.Reset();
                DisciplinaryCaseHeader.SetRange("Employee No", "Appraisal Header"."Employee No");
                if DisciplinaryCaseHeader.FindFirst() then
                    CurrReport.Skip;

                "Appraisal Header".CalcFields("Appraisal Header"."Calender Code");
                AppraisalCalender.Get("Appraisal Header"."Calender Code");
                if EmployeeRec."End of Probation Period" <> 0D then begin
                    if EmployeeRec."End of Probation Period" > AppraisalCalender."Long Term Objective End Date" then
                        CurrReport.Skip;
                end;

                if "Appraisal Header"."End Year Submition" > CreateDateTime(AppraisalCalender."EY Appraisal End Date", Time) then
                    CurrReport.Skip;
            end;

            trigger OnPreDataItem()
            begin
                if "Appraisal Header".GetFilter("Appraisal Header"."Calender Code") = '' then
                    Error('You have to select the calender');
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);
                HumanResourcesSetup.Get;
                AppraisalRatings.Reset();
                AppraisalRatings.SetRange("Rating Description", HumanResourcesSetup."One Point Eligibility");
                if AppraisalRatings.FindFirst() then
                    Evaluate(RatingForPassmark, AppraisalRatings.Rating);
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
        HumanResourcesSetup: Record "Human Resources Setup";
        AppraisalRatings: Record "Appraisal Ratings";
        RatingForCurrent: Integer;
        RatingForPassmark: Integer;
        IsEligible: Boolean;
        DisciplinaryCaseHeader: Record "Disciplinary Case Header";
        EmployeeRec: Record Employee;
        AppraisalCalender: Record "Appraisal Calender";
}

