report 52203440 "Curriculum Vitae"
{
    RDLCLayout = './ssrs/Curriculum Vitae.rdlc';
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;

    dataset
    {
        dataitem("Job Applications"; "Job Applications")
        {
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", "First Name";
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
            column(Initials_HrJobApplication; "Job Applications".Initials)
            {
            }
            column(SearchName_HrJobApplication; "Job Applications"."Search Name")
            {
            }
            column(PostalAddress_HrJobApplication; "Job Applications".Address)
            {
            }
            column(City_HrJobApplication; "Job Applications".City)
            {
            }
            column(PostCode_HrJobApplication; "Job Applications"."Post Code")
            {
            }
            column(County_HrJobApplication; "Job Applications".County)
            {
            }
            column(WorkPhoneNumber_HrJobApplication; "Job Applications"."E-Mail")
            {
            }
            column(CellPhoneNumber_HrJobApplication; "Job Applications"."Mobile Phone No.")
            {
            }
            column(EMail_HrJobApplication; "Job Applications"."Alt. Address Start Date")
            {
            }
            column(IDNumber_HrJobApplication; "Job Applications"."Birth Date")
            {
            }
            column(Gender_HrJobApplication; "Job Applications"."Social Security No.")
            {
            }
            column(CountryCode_HrJobApplication; "Job Applications"."Union Code")
            {
            }
            column(MaritalStatus_HrJobApplication; "Job Applications"."Manager No.")
            {
            }
            column(DateOfBirth_HrJobApplication; "Job Applications"."Cause of Inactivity Code")
            {
            }
            column(Citizenship_HrJobApplication; "Job Applications"."Total Absence (Base)")
            {
            }
            dataitem("Job Applicant Referees"; "Job Application Referees")
            {
                DataItemLink = "Application No" = FIELD("No.");
                column(FirstName_JobApplicantReferees; "Job Applicant Referees"."First Name")
                {
                }
                column(MiddleName_JobApplicantReferees; "Job Applicant Referees"."Middle Name")
                {
                }
                column(LastName_JobApplicantReferees; "Job Applicant Referees"."Last Name")
                {
                }
                column(Instituition_JobApplicantReferees; "Job Applicant Referees".Instituition)
                {
                }
                column(Position_JobApplicantReferees; "Job Applicant Referees".Position)
                {
                }
                column(Email_JobApplicantReferees; "Job Applicant Referees".Email)
                {
                }
                column(PhoneNo_JobApplicantReferees; "Job Applicant Referees"."Phone No.")
                {
                }
            }
            dataitem("Job Applicant Languages"; "Job Applicant Languages")
            {
                DataItemLink = "Profile No" = FIELD("No.");
                column(LanguageDescription_JobApplicantLanguages; "Job Applicant Languages".Language)
                {
                }
                column(Read_JobApplicantLanguages; "Job Applicant Languages".Read)
                {
                }
                column(Write_JobApplicantLanguages; "Job Applicant Languages".Write)
                {
                }
                column(Speak_JobApplicantLanguages; "Job Applicant Languages".Speak)
                {
                }
            }
            dataitem("Job Applicant Qualification"; "Job Applicant Qualification")
            {
                DataItemLink = "Job Applicant No" = FIELD("No.");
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
                column(Attachementpath_JobApplicantQualification; "Job Applicant Qualification"."Attachment path")
                {
                }
            }
            dataitem("Job Applicant Hobbies"; "Job Applicant Hobbies")
            {
                DataItemLink = "Job Application No" = FIELD("No.");
                column(HobbyCode_JobApplicantHobbies; "Job Applicant Hobbies"."Hobby Code")
                {
                }
                column(HobbyDescription_JobApplicantHobbies; "Job Applicant Hobbies"."Hobby Description")
                {
                }
            }
            dataitem("Job Applicant Work Experience"; "Job Applicant Work Experience")
            {
                DataItemLink = "Job Application No" = FIELD("No.");
                column(Position_JobApplicantWorkExperience; "Job Applicant Work Experience".Position)
                {
                }
                column(JobDescription_JobApplicantWorkExperience; "Job Applicant Work Experience"."Job Description")
                {
                }
                column(Institution_JobApplicantWorkExperience; "Job Applicant Work Experience".Institution)
                {
                }
                column(Period_JobApplicantWorkExperience; "Job Applicant Work Experience".Period)
                {
                }
                column(JobResponsibility_JobApplicantWorkExperience; "Job Applicant Work Experience"."Job Responsibility")
                {
                }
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
}

