report 52203507 "Job Responsibilities"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Job Responsibilities.rdlc';

    dataset
    {
        dataitem("HR Jobs"; "HR Jobs")
        {
            PrintOnlyIfDetail = true;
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
            column(JobID_HRJobs; "HR Jobs"."Job ID")
            {
            }
            column(Status_HRJobs; "HR Jobs".Status)
            {
            }
            column(PositionReportingto_HRJobs; "HR Jobs"."Position Reporting to")
            {
            }
            column(OccupiedPositions_HRJobs; "HR Jobs"."Occupied Positions")
            {
            }
            column(JobDescription_HRJobs; "HR Jobs"."Job Description")
            {
            }
            column(GlobalDimension1Code_HRJobs; "HR Jobs"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_HRJobs; "HR Jobs"."Global Dimension 2 Code")
            {
            }
            column(JobPurpose_HRJobs; "HR Jobs"."Job Purpose")
            {
            }
            dataitem("Hr Job Responsibility"; "Hr Job Responsibility")
            {
                DataItemLink = "Job ID" = FIELD("Job ID");
                column(ResponsibilityDescription_HrJobResponsibility; "Hr Job Responsibility"."Responsibility Description")
                {
                }
                dataitem("Job Resp. Specifications"; "Job Resp. Specifications")
                {
                    DataItemLink = "Job Id" = FIELD("Job ID");
                    column(Specification_JobRespSpecifications; "Job Resp. Specifications".Specification)
                    {
                    }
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

