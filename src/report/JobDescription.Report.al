report 52203504 "Job Description"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Job Description.rdlc';

    dataset
    {
        dataitem("HR Jobs"; "HR Jobs")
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
            column(CreatedBy_HRJobs; "HR Jobs"."Created By")
            {
            }
            column(SupervisorManager_HRJobs; "HR Jobs"."Supervisor/Manager")
            {
            }
            column(SupervisorName_HRJobs; "HR Jobs"."Supervisor Name")
            {
            }
            column(DateCreated_HRJobs; "HR Jobs"."Date Created")
            {
            }
            column(IsSupervisor_HRJobs; "HR Jobs"."Is Supervisor")
            {
            }
            column(NoSeries_HRJobs; "HR Jobs"."No. Series")
            {
            }
            column(NoofPositions_HRJobs; "HR Jobs"."No. of Positions")
            {
            }
            column(VacantPositions_HRJobs; "HR Jobs"."Vacant Positions")
            {
            }
            column(Grade_HRJobs; "HR Jobs".Grade)
            {
            }
            column(JobPurpose_HRJobs; "HR Jobs"."Job Purpose")
            {
            }
            column(ReportingtoDescription_HRJobs; "HR Jobs"."Reporting to Description")
            {
            }
            dataitem("Hr Job Requirements"; "Hr Job Requirements")
            {
                DataItemLink = "Job ID" = FIELD("Job ID");
                column(RequirmentDescription_HrJobRequirements; "Hr Job Requirements"."Requirment Description")
                {
                }
            }
            dataitem("Job Resp. Specifications"; "Job Resp. Specifications")
            {
                DataItemLink = "Job Id" = FIELD("Job ID");
                column(Specifaction_JobRespSpecifications; "Job Resp. Specifications".Specifaction)
                {
                }
            }
            dataitem("Hr Job Competencies"; "Hr Job Competencies")
            {
                DataItemLink = "Job ID" = FIELD("Job ID");
                column(CompetenceDescription_HrJobCompetencies; "Hr Job Competencies"."Competence Description")
                {
                }
            }

            trigger OnAfterGetRecord()
            begin

                "HR Jobs".CalcFields("HR Jobs"."Occupied Positions");
                if "HR Jobs"."No. of Positions" <> 0 then begin
                    "HR Jobs"."Vacant Positions" := ("HR Jobs"."No. of Positions" - "HR Jobs"."Occupied Positions");
                    "HR Jobs".Modify(true);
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
}

