report 52203503 "Job Applications Employees"
{
    DefaultLayout = RDLC;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = all;
    RDLCLayout = './ssrs/Job Applications Employees.rdlc';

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
            column(No_JobApplications; "Job Applications"."No.")
            {
            }
            column(FirstName_JobApplications; "Job Applications"."First Name")
            {
            }
            column(MiddleName_JobApplications; "Job Applications"."Middle Name")
            {
            }
            column(LastName_JobApplications; "Job Applications"."Last Name")
            {
            }
            column(Initials_JobApplications; "Job Applications".Initials)
            {
            }
            column(JobTitle_JobApplications; "Job Applications"."Job Title")
            {
            }
            column(SearchName_JobApplications; "Job Applications"."Search Name")
            {
            }
            column(Address_JobApplications; "Job Applications".Address)
            {
            }
            column(Address2_JobApplications; "Job Applications"."Address 2")
            {
            }
            column(City_JobApplications; "Job Applications".City)
            {
            }
            column(PostCode_JobApplications; "Job Applications"."Post Code")
            {
            }
            column(County_JobApplications; "Job Applications".County)
            {
            }
            column(PhoneNo_JobApplications; "Job Applications"."Phone No.")
            {
            }
            column(MobilePhoneNo_JobApplications; "Job Applications"."Mobile Phone No.")
            {
            }
            column(EMail_JobApplications; "Job Applications"."E-Mail")
            {
            }
            column(AltAddressCode_JobApplications; "Job Applications"."Alt. Address Code")
            {
            }
            column(AltAddressStartDate_JobApplications; "Job Applications"."Alt. Address Start Date")
            {
            }
            column(AltAddressEndDate_JobApplications; "Job Applications"."Alt. Address End Date")
            {
            }
            column(Picture_JobApplications; "Job Applications".Image)
            {
            }
            column(BirthDate_JobApplications; "Job Applications"."Birth Date")
            {
            }
            column(SocialSecurityNo_JobApplications; "Job Applications"."Social Security No.")
            {
            }
            column(UnionCode_JobApplications; "Job Applications"."Union Code")
            {
            }
            column(UnionMembershipNo_JobApplications; "Job Applications"."Union Membership No.")
            {
            }
            column(Gender_JobApplications; "Job Applications".Gender)
            {
            }
            column(CountryRegionCode_JobApplications; "Job Applications"."Country/Region Code")
            {
            }
            column(ManagerNo_JobApplications; "Job Applications"."Manager No.")
            {
            }
            column(EmplymtContractCode_JobApplications; "Job Applications"."Emplymt. Contract Code")
            {
            }
            column(StatisticsGroupCode_JobApplications; "Job Applications"."Statistics Group Code")
            {
            }
            column(EmploymentDate_JobApplications; "Job Applications"."Employment Date")
            {
            }
            column(Status_JobApplications; "Job Applications".Status)
            {
            }
            column(InactiveDate_JobApplications; "Job Applications"."Inactive Date")
            {
            }
            column(CauseofInactivityCode_JobApplications; "Job Applications"."Cause of Inactivity Code")
            {
            }
            column(TerminationDate_JobApplications; "Job Applications"."Termination Date")
            {
            }
            column(GroundsforTermCode_JobApplications; "Job Applications"."Grounds for Term. Code")
            {
            }
            column(GlobalDimension1Code_JobApplications; "Job Applications"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_JobApplications; "Job Applications"."Global Dimension 2 Code")
            {
            }
            column(ResourceNo_JobApplications; "Job Applications"."Resource No.")
            {
            }
            column(Comment_JobApplications; "Job Applications".Comment)
            {
            }
            column(LastDateModified_JobApplications; "Job Applications"."Last Date Modified")
            {
            }
            column(DateFilter_JobApplications; "Job Applications"."Date Filter")
            {
            }
            column(GlobalDimension1Filter_JobApplications; "Job Applications"."Global Dimension 1 Filter")
            {
            }
            column(GlobalDimension2Filter_JobApplications; "Job Applications"."Global Dimension 2 Filter")
            {
            }
            column(CauseofAbsenceFilter_JobApplications; "Job Applications"."Cause of Absence Filter")
            {
            }
            column(TotalAbsenceBase_JobApplications; "Job Applications"."Total Absence (Base)")
            {
            }
            column(Extension_JobApplications; "Job Applications".Extension)
            {
            }
            column(EmployeeNoFilter_JobApplications; "Job Applications"."Employee No. Filter")
            {
            }
            column(Pager_JobApplications; "Job Applications".Pager)
            {
            }
            column(FaxNo_JobApplications; "Job Applications"."Fax No.")
            {
            }
            column(CompanyEMail_JobApplications; "Job Applications"."Company E-Mail")
            {
            }
            column(Title_JobApplications; "Job Applications".Title)
            {
            }
            column(SalespersPurchCode_JobApplications; "Job Applications"."Salespers./Purch. Code")
            {
            }
            column(NoSeries_JobApplications; "Job Applications"."No. Series")
            {
            }
            column(LastModifiedDateTime_JobApplications; "Job Applications"."Last Modified Date Time")
            {
            }
            column(EmployeePostingGroup_JobApplications; "Job Applications"."Employee Posting Group")
            {
            }
            column(BankBranchNo_JobApplications; "Job Applications"."Bank Branch No.")
            {
            }
            column(BankAccountNo_JobApplications; "Job Applications"."Bank Account No.")
            {
            }
            column(IBAN_JobApplications; "Job Applications".IBAN)
            {
            }
            column(Balance_JobApplications; "Job Applications".Balance)
            {
            }
            column(SWIFTCode_JobApplications; "Job Applications"."SWIFT Code")
            {
            }
            column(ApplicationMethod_JobApplications; "Job Applications"."Application Method")
            {
            }
            column(Image_JobApplications; "Job Applications".Image)
            {
            }
            column(PrivacyBlocked_JobApplications; "Job Applications"."Privacy Blocked")
            {
            }
            column(CostCenterCode_JobApplications; "Job Applications"."Cost Center Code")
            {
            }
            column(CostObjectCode_JobApplications; "Job Applications"."Cost Object Code")
            {
            }
            column(Id_JobApplications; "Job Applications".Id)
            {
            }
            column(FullName_JobApplications; "Job Applications"."Full Name")
            {
            }
            column(NationalID_JobApplications; "Job Applications"."National ID")
            {
            }
            column(Age_JobApplications; "Job Applications".Age)
            {
            }
            column(PhysicalAddress_JobApplications; "Job Applications"."Physical Address")
            {
            }
            column(Grade_JobApplications; "Job Applications".Grade)
            {
            }
            column(NatureOfEmployment_JobApplications; "Job Applications"."Nature Of Employment")
            {
            }
            column(GlobalDimension1Name_JobApplications; "Job Applications"."Global Dimension 1 Name")
            {
            }
            column(NHIFNumber_JobApplications; "Job Applications"."NHIF Number")
            {
            }
            column(NSSFNumber_JobApplications; "Job Applications"."NSSF Number")
            {
            }
            column(KRANumber_JobApplications; "Job Applications"."KRA Number")
            {
            }
            column(MaritalStatus_JobApplications; "Job Applications"."Marital Status")
            {
            }
            column(SuspendLeaveApplication_JobApplications; "Job Applications"."Suspend Leave Application")
            {
            }
            column(SuspendPay_JobApplications; "Job Applications"."Suspend Pay")
            {
            }
            column(DateofLeaving_JobApplications; "Job Applications"."Date of Leaving")
            {
            }
            column(Disabled_JobApplications; "Job Applications".Disabled)
            {
            }
            column(DescribeDisability_JobApplications; "Job Applications"."Describe Disability")
            {
            }
            column(SurrenderedImprest_JobApplications; "Job Applications"."Surrendered Imprest")
            {
            }
            column(UnserendedImprest_JobApplications; "Job Applications"."Unserended Imprest")
            {
            }
            column(BalanceLCY_JobApplications; "Job Applications"."Balance (LCY)")
            {
            }
            column(EndofProbationPeriod_JobApplications; "Job Applications"."End of Probation Period")
            {
            }
            column(EndofContractDate_JobApplications; "Job Applications"."End of Contract Date")
            {
            }
            column(AnnualLeaveBalance_JobApplications; "Job Applications"."Annual Leave Balance")
            {
            }
            column(MartenityLeaveBalance_JobApplications; "Job Applications"."Martenity Leave Balance")
            {
            }
            column(StudyLeaveBalance_JobApplications; "Job Applications"."Study Leave Balance")
            {
            }
            column(PartenityLeaveBalance_JobApplications; "Job Applications"."Partenity Leave Balance")
            {
            }
            column(CompasionateLeaveBalance_JobApplications; "Job Applications"."Compasionate Leave Balance")
            {
            }
            column(CompulsoryLeaveBalance_JobApplications; "Job Applications"."Compulsory Leave Balance")
            {
            }
            column(TerminalLeaveBalance_JobApplications; "Job Applications"."Terminal Leave Balance")
            {
            }
            column(UnpaidLeaveBalance_JobApplications; "Job Applications"."Unpaid Leave Balance")
            {
            }
            column(MaxImprestAmount_JobApplications; "Job Applications"."Max Imprest Amount")
            {
            }
            column(GlobalDimension3Code_JobApplications; "Job Applications"."Global Dimension 3 Code")
            {
            }
            column(PeriodToRetirement_JobApplications; "Job Applications"."Period To Retirement")
            {
            }
            column(JobDescription_JobApplications; "Job Applications"."Job Description")
            {
            }
            column(ServicePeriod_JobApplications; "Job Applications"."Service Period")
            {
            }
            column(PayrollScale_JobApplications; "Job Applications"."Payroll Scale")
            {
            }
            column(NoticePeriod_JobApplications; "Job Applications"."Notice Period")
            {
            }
            column(MaximumApplicableTrainings_JobApplications; "Job Applications"."Maximum Applicable Trainings")
            {
            }
            column(FOSAAccountNo_JobApplications; "Job Applications"."FOSA Account No")
            {
            }
            column(ReasonForPaySuspension_JobApplications; "Job Applications"."Reason For Pay Suspension")
            {
            }
            column(PercentageToHold_JobApplications; "Job Applications"."Percentage To Hold")
            {
            }
            column(ProbabtionExtendedBy_JobApplications; "Job Applications"."Probabtion Extended By")
            {
            }
            column(NewProbationPeriodEndDate_JobApplications; "Job Applications"."New Probation Period End Date")
            {
            }
            column(ReasonsForExtension_JobApplications; "Job Applications"."Reasons For Extension")
            {
            }
            column(BosaAccountNo_JobApplications; "Job Applications"."Bosa Account No")
            {
            }
            column(UserID_JobApplications; "Job Applications"."User ID")
            {
            }
            column(ProbationStatus_JobApplications; "Job Applications"."Probation Status")
            {
            }
            column(ProbationPeriodExtended_JobApplications; "Job Applications"."Probation Period Extended")
            {
            }
            column(PayrollNumber_JobApplications; "Job Applications"."Payroll Number")
            {
            }
            column(BoardMember_JobApplications; "Job Applications"."Board Member")
            {
            }
            column(JobApplicationstatus_JobApplications; "Job Applications"."Job Application status")
            {
            }
            column(RequisitionNo_JobApplications; "Job Applications"."Requisition No")
            {
            }
            column(ProfileNo_JobApplications; "Job Applications"."Profile No")
            {
            }
            column(CoverLetter_JobApplications; "Job Applications"."Cover Letter")
            {
            }
            column(CurriculumVitae_JobApplications; "Job Applications"."Curriculum Vitae")
            {
            }

            trigger OnPreDataItem()
            begin
                CompanyInformation.Get;
                CompanyInformation.CalcFields(Picture);

                if StartDate = 0D then
                    Error('Start date must have a value');

                if EndDate = 0D then
                    Error('End date must have a value');
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Start Date"; StartDate)
                {
                }
                field("End Date"; EndDate)
                {

                    trigger OnValidate()
                    begin
                        if EndDate <> 0D then begin
                            if StartDate = 0D then
                                Error('Start date must have a value');
                            if EndDate < StartDate then
                                Error('End date cannot be less than start date');
                        end;
                    end;
                }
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

