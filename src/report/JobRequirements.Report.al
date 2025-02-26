report 52203506 "Job Requirements"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Job Requirements.rdlc';

    dataset
    {
        dataitem("HR Jobs"; "HR Jobs")
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "Job ID";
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
            column(GlobalDimension1Code_HRJobs; "HR Jobs"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_HRJobs; "HR Jobs"."Global Dimension 2 Code")
            {
            }
            column(JobDescription_HRJobs; "HR Jobs"."Job Description")
            {
            }
            column(JobPurpose_HRJobs; "HR Jobs"."Job Purpose")
            {
            }
            dataitem("Hr Job Requirements"; "Hr Job Requirements")
            {
                DataItemLink = "Job ID" = FIELD("Job ID");
                column(Requirement_HrJobRequirements; "Hr Job Requirements".Requirement)
                {
                }
                dataitem("Job Req. Specifications"; "Job Req. Specifications")
                {
                    DataItemLink = "Job Id" = FIELD("Job ID");
                    column(RequirementSpecifiaction_JobReqSpecifications; "Job Req. Specifications"."Requirement Specifiaction")
                    {
                    }
                }

                trigger OnAfterGetRecord()
                begin

                    if HRJobs.Get("Hr Job Requirements"."Job ID") then
                        JobDesription := HRJobs."Job Description";
                end;

                trigger OnPreDataItem()
                begin
                    CompanyInformation.Get;
                    CompanyInformation.CalcFields(Picture);
                end;
            }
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
        JobDesription: Text;
        HRJobs: Record "HR Jobs";
}

