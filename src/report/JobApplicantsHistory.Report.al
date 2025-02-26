report 52203502 "Job Applicants History"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Job Applicants History.rdlc';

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
            column(ResidentialAddress_HrJobApplication; "Job Applications"."Address 2")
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
            column(HomePhoneNumber_HrJobApplication; "Job Applications"."Phone No.")
            {
            }
            column(CellPhoneNumber_HrJobApplication; "Job Applications"."Mobile Phone No.")
            {
            }
            column(WorkPhoneNumber_HrJobApplication; "Job Applications"."E-Mail")
            {
            }
            column(Ext_HrJobApplication; "Job Applications"."Alt. Address Code")
            {
            }
            column(EMail_HrJobApplication; "Job Applications"."Alt. Address Start Date")
            {
            }
            column(Picture_HrJobApplication; "Job Applications".Image)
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
            column(Status_HrJobApplication; "Job Applications"."Union Membership No.")
            {
            }
            column(Comment_HrJobApplication; "Job Applications".Gender)
            {
            }
            column(FaxNumber_HrJobApplication; "Job Applications"."Country/Region Code")
            {
            }
            column(MaritalStatus_HrJobApplication; "Job Applications"."Manager No.")
            {
            }
            column(Colour_HrJobApplication; "Job Applications"."Emplymt. Contract Code")
            {
            }
            column(DrivingLicence_HrJobApplication; "Job Applications"."Employment Date")
            {
            }
            column(Disabled_HrJobApplication; "Job Applications".Disabled)
            {
            }
            column(HealthAssesment_HrJobApplication; "Job Applications".Status)
            {
            }
            column(HealthAssesmentDate_HrJobApplication; "Job Applications"."Inactive Date")
            {
            }
            column(DateOfBirth_HrJobApplication; "Job Applications"."Cause of Inactivity Code")
            {
            }
            column(Age_HrJobApplication; "Job Applications"."Termination Date")
            {
            }
            column(AdditionalLanguage_HrJobApplication; "Job Applications"."Global Dimension 1 Code")
            {
            }
            column(PrimarySkillsCategory_HrJobApplication; "Job Applications"."Global Dimension 2 Code")
            {
            }
            column(Level_HrJobApplication; "Job Applications"."Resource No.")
            {
            }
            column(TerminationCategory_HrJobApplication; "Job Applications".Comment)
            {
            }
            column(PostalAddress2_HrJobApplication; "Job Applications"."Last Date Modified")
            {
            }
            column(PostalAddress3_HrJobApplication; "Job Applications"."Date Filter")
            {
            }
            column(ResidentialAddress2_HrJobApplication; "Job Applications"."Global Dimension 1 Filter")
            {
            }
            column(ResidentialAddress3_HrJobApplication; "Job Applications"."Global Dimension 2 Filter")
            {
            }
            column(PostCode2_HrJobApplication; "Job Applications"."Cause of Absence Filter")
            {
            }
            column(Citizenship_HrJobApplication; "Job Applications"."Total Absence (Base)")
            {
            }
            column(DisablingDetails_HrJobApplication; "Job Applications".Extension)
            {
            }
            column(DisabilityGrade_HrJobApplication; "Job Applications"."Employee No. Filter")
            {
            }
            column(PassportNumber_HrJobApplication; "Job Applications".Pager)
            {
            }
            column(V2ndSkillsCategory_HrJobApplication; "Job Applications"."Fax No.")
            {
            }
            column(V3rdSkillsCategory_HrJobApplication; "Job Applications"."Company E-Mail")
            {
            }
            column(Region_HrJobApplication; "Job Applications".Title)
            {
            }
            column(PINNumber_HrJobApplication; "Job Applications".IBAN)
            {
            }
            column(JobAppliedFor_HrJobApplication; "Job Applications".Balance)
            {
            }
            column(EmployeeRequisitionNo_HrJobApplication; "Job Applications"."SWIFT Code")
            {
            }
            column(NoSeries_HrJobApplication; "Job Applications"."No. Series")
            {
            }
            column(FullName_HrJobApplication; "Job Applications"."Full Name")
            {
            }
            column(RequisitionNo_HrJobApplication; "Job Applications"."Requisition No")
            {
            }
            column(JobTitle_JobApplications; "Job Applications"."Job Title")
            {
            }
            column(JobDescription_JobApplications; "Job Applications"."Job Description")
            {
            }
            column(JobApplicationstatus_JobApplications; "Job Applications"."Job Application status")
            {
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
            area(content)
            {
            }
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
        StartDate: Date;
        EndDate: Date;
}

