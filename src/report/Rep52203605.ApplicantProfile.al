report 52203605 "Applicant Profile"
{
    Caption = 'Applicant Profile';
    RDLCLayout = './ssrs/ApplicantProfile.rdl';
    dataset
    {
        dataitem(JobApplicantProfiles; "Job Applicant Profiles")
        {
              column(CompanyPicture; CompanyInfo.Picture)
            {

            }
            column(Mission;CompanyInfo.Mission)
            {
            }
            column(Vision;CompanyInfo.Vision)
            {
            }
            column(CompanyAddress1; CompanyAddr[1])
            {
            }
            column(CompanyAddress2; CompanyAddr[2])
            {
            }
            column(CompanyAddress3; CompanyAddr[3])
            {
            }
            column(CompanyAddress4; CompanyAddr[4])
            {
            }
            column(CompanyAddress5; CompanyAddr[5])
            {
            }
            column(CompanyAddress6; CompanyAddr[6])
            {
            }
            column(CompanyAddress7; CompanyAddr[7])
            {
            }
            column(CompanyAddress8; CompanyAddr[8])
            {
            }
            column(No; "No.")
            {
            }
            column(FullName; "Full Name")
            {
            }
            column(FirstName; "First Name")
            {
            }
            column(LastName; "Last Name")
            {
            }
            column(MiddleName; "Middle Name")
            {
            }
            column(Gender; Gender)
            {
            }
            column(Religion; Religion)
            {
            }
            column(Ethnicity; Ethnicity)
            {
            }
            column(Address; Address)
            {
            }
            column(Address2; "Address 2")
            {
            }
            column(CountryRegionCode; "Country/Region Code")
            {
            }
            column(County; County)
            {
            }
            column(SubCounty; "Sub County")
            {
            }
            column(City; City)
            {
            }
            column(MobilePhoneNo; "Mobile Phone No.")
            {
            }
            column(PhoneNo; "Phone No.")
            {
            }
            column(EMail; "E-Mail")
            {
            }
            column(BirthDate; "Birth Date")
            {
            }
            column(Disabled; format(Disabled))
            {
            }
            column(Describe_Disability;"Describe Disability")
            {
            }
            column(SHIF_Number;"SHIF Number")
            {
            }
            column(NationalID; "National ID")
            {
            }
            column(NSSFNumber; "NSSF Number")
            {
            }
            column(KRANumber; "KRA Number")
            {
            }
            column(SHIF_NumberSHIF_Number;"SHIF Number")
            {
            }
            dataitem("Applicant Work Experience";"Applicant Work Experience")
            {
                DataItemLink = "Applicant No" = field("No.");
                DataItemLinkReference = JobApplicantProfiles;
                column(WorkExpSector; Sector)
                {
                }
                column(WorkExpPosition; "Job Description")
                {
                }
                column(WorkExpInstitution; Institution)
                {
                }
                column(WorkExpPeriod; Period)
                {
                }
                column(WorkExpJobResponsibility; "Job Responsibility")
                {
                }
                column(WorkExpStartDate; "Start Date")
                {
                }
                column(WorkExpEndDate; "End Date")
                {
                }
                column(WorkExpCurrentlyWorkingHere; format("Currently Working Here"))
                {
                }
            }
            dataitem("Job Applicant Referees"; "Job Applicant Referees")
            {
                DataItemLink = "Job Applicant No" = field("No.");
                DataItemLinkReference = JobApplicantProfiles;
                column(RefereeFirstName; "First Name")
                {
                }
                column(RefereeMiddleName; "Middle Name")
                {
                }
                column(RefereeLastName; "Last Name")
                {
                }
                column(RefereeInstitution; Instituition)
                {
                }
                column(RefereePosition; Position)
                {
                }
                column(RefereeEmail; Email)
                {
                }
                column(RefereePhoneNo; "Phone No.")
                {
                }
            }
            dataitem(ApplicantQualification;"Job Applicant Qualification")
            {
                DataItemLink = "Job Applicant No" = field("No.");
                DataItemLinkReference = JobApplicantProfiles;
                column(QualificationSector; Sector)
                {
                }
                column(QualificationLevel; Level)
                {
                }
                column(QualificationAcademic; "Academic Qualification")
                {
                }
                column(QualificationAttainment; Attainment)
                {
                }
                column(QualificationSpecialization; Specialization)
                {
                }
                column(QualificationFromDate; "From Date")
                {
                }
                column(QualificationToDate; "To Date")
                {
                }
                column(QualificationDescription; Description)
                {
                }
                column(QualificationInstitution; Institution)
                {
                }
            }
            dataitem(ApplicantProfQualification;"Applicant Prof Qualification")
            {
                DataItemLink = "Job Applicant No" = field("No.");
                DataItemLinkReference = JobApplicantProfiles;
                column(ProfQualification; Qualification)
                {
                }
                column(ProfExaminer; "Professional Examiner")
                {
                }
                column(ProfInstitution; Institution)
                {
                }
                column(ProfCertificateNo; "Certificate No")
                {
                }
                column(ProfDateAttained; "Date Attained")
                {
                }
                column(ProfFromDate; "From Date")
                {
                }
                column(ProfToDate; "To Date")
                {
                }
                column(ProfOngoing; Ongoing)
                {
                }
                column(ProfSpecialization; Specialization)
                {
                }
            }
            dataitem(ApplicantMembership;"Applicant Membership")
            {
                DataItemLink = "Applicant No." = field("No.");
                DataItemLinkReference = JobApplicantProfiles;
                column(MembershipBody; "Membership Body")
                {
                }
                column(MembershipCategory; "Membership Category")
                {
                }
                column(MembershipNo; "Membership No")
                {
                }
                column(OtherMembership; "Other Membership")
                {
                }
                column(RenewalFrequency; "Renewal Frequency")
                {
                }
                column(RenewalCost; "Renewal Cost")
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
       
    }
     var
        ResponsibilityCenter: Record "Responsibility Center";
        CompanyInfo: Record "Company Information";
        CompanyAddr: array[8] of Text[100];
        FormatAddr: Codeunit "Format Address";
        RespCenter: Record "Responsibility Center";
        UserSetup: Record "User Setup";
            trigger OnPreReport()
    begin
        if CompanyInfo.get() then begin
            CompanyInfo.CalcFields(Picture);
            UserSetup.Get(UserId);
            FormatAddr.GetCompanyAddr(UserSetup."Sales Resp. Ctr. Filter", RespCenter, CompanyInfo, CompanyAddr);
        end;
    end;
}
