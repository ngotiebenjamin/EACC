report 52203501 "Job Applicant Qualifications"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Job Applicant Qualifications.rdlc';

    dataset
    {
        dataitem("Job Applications"; "Job Applications")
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
            column(JobAppliedFor_HrJobApplication; "Job Applications".Balance)
            {
            }
            column(JobApplicationNo_HrJobApplication; "Job Applications"."No.")
            {
            }
            column(FirstName_HrJobApplication; "Job Applications"."First Name")
            {
            }
            column(MiddleName_HrJobApplication; "Job Applications"."Middle Name")
            {
            }
            column(LastName_HrJobApplication; "Job Applications"."Last Name")
            {
            }
            dataitem("Job Applicant Qualification"; "Job Applicant Qualification")
            {
                DataItemLink = "Job Applicant No" = FIELD("No.");
                column(EmployeeNo_JobApplicantQualification; "Job Applicant Qualification"."Job Applicant No")
                {
                }
                column(LineNo_JobApplicantQualification; "Job Applicant Qualification"."Line No.")
                {
                }
                column(QualificationCode_JobApplicantQualification; "Job Applicant Qualification".Level)
                {
                }
                column(FromDate_JobApplicantQualification; "Job Applicant Qualification"."From Date")
                {
                }
                column(ToDate_JobApplicantQualification; "Job Applicant Qualification"."To Date")
                {
                }
                column(Type_JobApplicantQualification; "Job Applicant Qualification".Type)
                {
                }
                column(Description_JobApplicantQualification; "Job Applicant Qualification".Description)
                {
                }
                column(InstitutionCompany_JobApplicantQualification; "Job Applicant Qualification"."Institution/Company")
                {
                }
                column(Cost_JobApplicantQualification; "Job Applicant Qualification".Cost)
                {
                }
                column(CourseGrade_JobApplicantQualification; "Job Applicant Qualification"."Course Grade")
                {
                }
                column(EmployeeStatus_JobApplicantQualification; "Job Applicant Qualification"."Employee Status")
                {
                }
                column(Comment_JobApplicantQualification; "Job Applicant Qualification".Comment)
                {
                }
                column(ExpirationDate_JobApplicantQualification; "Job Applicant Qualification"."Expiration Date")
                {
                }
                column(Attachementpath_JobApplicantQualification; "Job Applicant Qualification"."Attachement path")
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
}

