codeunit 52203473 "Job Application Management"
{

    trigger OnRun()
    begin
    
        GetParsedData('002','{}' )
    end;

    local procedure "****************Qualification Functions***********************"()
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnGetQualifiedApplicants(JobRequisition: Record "Job Requisition")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnBeforeGetQualifiedApplicants(JobRequisition: Record "Job Requisition")
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnAfterGetQualifiedApplicants(JobRequisition: Record "Job Requisition")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Job Application Management", 'IanOnGetQualifiedApplicants', '', false, false)]
    procedure IanGetQualifiedApplicants(JobRequisition: Record "Job Requisition")
    var
        HrJobApplication: Record "Job Applications";
        DidNotPassHighPriorityReq: Boolean;
        DidNotPassMediumPriorityReq: Boolean;
        DidNotPassLowPriorityReq: Boolean;
        HighPriorityReqExist: Boolean;
        MediumPriorityReqExist: Boolean;
        LowPriorityReqExist: Boolean;
        ReqWithAttachementExist: Boolean;
        DidNotProvedAttachements: Boolean;
        UnqualifiedCount: Integer;
        QualifiedCount: Integer;
        HRJobs: Record "HR Jobs";
        PassMark: Decimal;
        TotalScore: Decimal;
        HrJobAppReqAnalysis: Record "Hr Job App  Req Analysis";
        JobReqSpecifications: Record "Job Req. Specifications";
        QualificationCriteria: Record "Qualification Criteria";
        CheckAge: Boolean;
        CheckGender: Boolean;
        CheckSector: Boolean;
        CheckExperience: Boolean;
    begin

        IanOnBeforeGetQualifiedApplicants(JobRequisition);
        QualifiedCount := 0;
        UnqualifiedCount := 0;
        CheckAge := false;
        CheckGender := false;
        CheckSector := false;
        CheckExperience := false;
        QualificationCriteria.Reset();
        QualificationCriteria.SetRange("Requisition No", JobRequisition."Requisition No");
        QualificationCriteria.SetRange(Criteria, QualificationCriteria.Criteria::Age);
        if QualificationCriteria.FindFirst() then
            CheckAge := true;

        QualificationCriteria.Reset();
        QualificationCriteria.SetRange("Requisition No", JobRequisition."Requisition No");
        QualificationCriteria.SetRange(Criteria, QualificationCriteria.Criteria::Gender);
        if QualificationCriteria.FindFirst() then
            CheckGender := true;

        QualificationCriteria.Reset();
        QualificationCriteria.SetRange("Requisition No", JobRequisition."Requisition No");
        QualificationCriteria.SetRange(Criteria, QualificationCriteria.Criteria::Sector);
        if QualificationCriteria.FindFirst() then
            CheckSector := true;
        QualificationCriteria.Reset();
        QualificationCriteria.SetRange("Requisition No", JobRequisition."Requisition No");
        QualificationCriteria.SetRange(Criteria, QualificationCriteria.Criteria::Age);
        if QualificationCriteria.FindFirst() then
            CheckExperience := true;


        if HRJobs.Get(JobRequisition."Job Id") then
            PassMark := HRJobs."Pass Mark";
        HrJobApplication.Reset();
        HrJobApplication.SetRange("Requisition No", JobRequisition."Requisition No");
        HrJobApplication.SetRange("Job Application status", HrJobApplication."Job Application status"::Application);
        if HrJobApplication.FindSet then begin
            repeat
                if IanCheckIfApplicantMeetsRequirements(JobRequisition."Requisition No", HrJobApplication."Profile No") then begin
                    IanMarkApplicantAsQualified(HrJobApplication);
                    QualifiedCount += 1;
                end;
                if not (IanCheckIfApplicantMeetsRequirements(JobRequisition."Requisition No", HrJobApplication."Profile No")) then begin
                    IanMarkApplicantAsNotQualified(HrJobApplication, 'Qualification');
                    UnqualifiedCount += 1;
                end;
            until HrJobApplication.Next = 0;
        end;
        if CheckExperience then begin
            HrJobApplication.Reset();
            HrJobApplication.SetRange("Requisition No", JobRequisition."Requisition No");
            HrJobApplication.SetRange("Job Application status", HrJobApplication."Job Application status"::Application);
            if HrJobApplication.FindSet then begin
                repeat
                    if IanCheckIfApplicantMeetsExperienceRequirement(JobRequisition."Requisition No", HrJobApplication."Profile No") then begin
                        IanMarkApplicantAsQualified(HrJobApplication);
                        QualifiedCount += 1;
                    end else begin
                        IanMarkApplicantAsNotQualified(HrJobApplication, 'Experience');
                        UnqualifiedCount += 1;
                    end;
                until HrJobApplication.Next = 0;
            end;
        end;


        if CheckSector then begin
            HrJobApplication.Reset();
            HrJobApplication.SetRange("Requisition No", JobRequisition."Requisition No");
            HrJobApplication.SetFilter("Job Application status", '%1|%2', HrJobApplication."Job Application status"::"Long Listed", HrJobApplication."Job Application status"::Unsuccessful);
            if HrJobApplication.FindSet then begin
                repeat
                    if IanCheckIfApplicantMeetsSectorRequirements(JobRequisition."Requisition No", HrJobApplication."Profile No") and IanCheckIfApplicantMeetsRequirements(JobRequisition."Requisition No", HrJobApplication."Profile No") then begin
                        IanMarkApplicantAsQualified(HrJobApplication);
                        QualifiedCount += 1;
                    end else begin
                        IanMarkApplicantAsNotQualified(HrJobApplication, 'Sector');
                        UnqualifiedCount += 1;
                    end;
                until HrJobApplication.Next = 0;
            end;
        end;

        if CheckAge then begin
            HrJobApplication.Reset();
            HrJobApplication.SetRange("Requisition No", JobRequisition."Requisition No");
            HrJobApplication.SetFilter("Job Application status", '%1|%2', HrJobApplication."Job Application status"::"Long Listed", HrJobApplication."Job Application status"::Unsuccessful);
            if HrJobApplication.FindSet then begin
                repeat
                    if IanCheckIfApplicantMeetsAgeRequirement(JobRequisition."Requisition No", HrJobApplication."No.") and IanCheckIfApplicantMeetsRequirements(JobRequisition."Requisition No", HrJobApplication."Profile No") and
                      IanCheckIfApplicantMeetsSectorRequirements(JobRequisition."Requisition No", HrJobApplication."Profile No") then begin
                        IanMarkApplicantAsQualified(HrJobApplication);
                        QualifiedCount += 1;
                    end else begin
                        IanMarkApplicantAsNotQualified(HrJobApplication, 'Age');
                        UnqualifiedCount += 1;
                    end;
                until HrJobApplication.Next = 0;
            end;
        end;

        if CheckGender then begin
            HrJobApplication.Reset();
            HrJobApplication.SetRange("Requisition No", JobRequisition."Requisition No");
            HrJobApplication.SetFilter("Job Application status", '%1|%2', HrJobApplication."Job Application status"::"Long Listed", HrJobApplication."Job Application status"::Unsuccessful);
            if HrJobApplication.FindSet then begin
                repeat
                    if IanCheckIfApplicantMeetsGenderRequirement(JobRequisition."Requisition No", HrJobApplication."No.") and IanCheckIfApplicantMeetsAgeRequirement(JobRequisition."Requisition No", HrJobApplication."No.")
                       and IanCheckIfApplicantMeetsRequirements(JobRequisition."Requisition No", HrJobApplication."Profile No") and IanCheckIfApplicantMeetsSectorRequirements(JobRequisition."Requisition No", HrJobApplication."Profile No") then begin
                        IanMarkApplicantAsQualified(HrJobApplication);
                        QualifiedCount += 1;
                    end else begin
                        IanMarkApplicantAsNotQualified(HrJobApplication, 'Gender');
                        UnqualifiedCount += 1;
                    end;
                until HrJobApplication.Next = 0;
            end;
        end;


        Message('Qualified Applicants are %1 \ Unqualified applicants are %2', QualifiedCount, UnqualifiedCount);

        IanOnAfterGetQualifiedApplicants(JobRequisition);
    end;

    local procedure IanCheckIfApplicantMeetsRequirements(RequisitionNo: Code[20]; ApplicantNo: Code[20]): Boolean
    var
        JobReqSpecifications: Record "Job Req. Specifications";
        JobApplicantQualification: Record "Job Applicant Qualification";
        JobApplications: Record "Job Applications";
        JobRequisition: Record "Job Requisition";
        QualificationCriteria: Record "Qualification Criteria";
    begin
        QualificationCriteria.Reset();
        QualificationCriteria.SetRange(Criteria, QualificationCriteria.Criteria::Qualifications);
        QualificationCriteria.SetRange("Requisition No", RequisitionNo);
        if QualificationCriteria.FindFirst() then begin
            JobRequisition.Get(RequisitionNo);
            JobReqSpecifications.Reset();
            JobReqSpecifications.SetRange("Job Id", JobRequisition."Job Id");
            JobReqSpecifications.SetRange(Nature, JobReqSpecifications.Nature::Academic);
            if JobReqSpecifications.FindSet then begin
                repeat
                    JobApplicantQualification.Reset();
                    JobApplicantQualification.SetRange("Job Applicant No", ApplicantNo);
                    if (QualificationCriteria.Level <> '') then
                        JobApplicantQualification.SetRange(Level, JobReqSpecifications."Level/Examiner");
                    JobApplicantQualification.SetRange(Nature, JobApplicantQualification.Nature::Academic);
                    //   JobApplicantQualification.SetRange("Academic Qualification", JobReqSpecifications."Level/Examiner Description");
                    if JobApplicantQualification.FindFirst() then begin
                        if QualificationCriteria."Prefered Sector" <> '' then
                            if GetAcademicSector(JobApplicantQualification."Academic Qualification") <> GetAcademicSector(JobReqSpecifications."Level/Examiner Description") then
                                exit(false);
                        exit(true);
                    end;

                until JobReqSpecifications.Next = 0;
            end;
        end;
        exit(true);
    end;

    local procedure GetAcademicSector("Academic Qualification": Text[150]): Text
    Var
        AcademicQualification: Record "Academic Qualification";
    begin
        AcademicQualification.Reset();
        AcademicQualification.SetRange(Qualification, "Academic Qualification");
        if AcademicQualification.FindFirst() then
            exit(AcademicQualification."Academic Sector");
    end;

    local procedure IanMarkApplicantAsQualified(HrJobApplication: Record "Job Applications")
    var
        JobApp: Record "Job Applications";
    begin
        IanOnBeforeMarkApplicantAsQualified(HrJobApplication);
        JobApp.Reset();
        JobApp.SetRange("No.", HrJobApplication."No.");
        if JobApp.findfirst() then begin
            JobApp.Validate("Job Application status", JobApp."Job Application status"::"Long Listed");
            JobApp.Modify(true);
        end;
        IanOnAfterMarkApplicantAsQualified(HrJobApplication);
    end;

    procedure IanMarkApplicantAsNotQualified(HrJobApplication: Record "Job Applications"; Reason: Text)
    var
        JobApp: Record "Job Applications";
    begin
        IanOnBeforeMarkApplicantAsUnQualified(HrJobApplication);
        JobApp.Reset();
        JobApp.SetRange("No.", HrJobApplication."No.");
        if JobApp.findfirst() then begin
            JobApp."Unsuccessful Reason" := Reason;
            JobApp.Validate("Job Application status", JobApp."Job Application status"::Unsuccessful);
            JobApp.Modify(true);
        end;
        IanOnAfterMarkApplicantAsUnQualified(HrJobApplication);
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeMarkApplicantAsQualified(HrJobApplication: Record "Job Applications")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeMarkApplicantAsUnQualified(HrJobApplication: Record "Job Applications")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnAfterMarkApplicantAsQualified(HrJobApplication: Record "Job Applications")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnAfterMarkApplicantAsUnQualified(HrJobApplication: Record "Job Applications")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Job Application Management", 'IanOnBeforeGetQualifiedApplicants', '', false, false)]
    local procedure IanRecordServiceDeliveryTime(JobRequisition: Record "Job Requisition")
    begin
        JobRequisition."Date For Qualification" := Today;
        JobRequisition.Modify(true);
    end;

    //[Scope('Personalization')]
    procedure IanGenerateEmployeeRequirementEntries(ProfileNo: Code[20]; RequisitionNo: Code[20]): Code[20]
    var
        JobApplications: Record "Job Applications";
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        ApplicatinNo: Code[20];
        JobApplicantProfiles: Record "Job Applicant Profiles";
        HRJobs: Record "HR Jobs";
        JobReqSpecifications: Record "Job Req. Specifications";
        HrJobReqAnalysis: Record "Hr Job App  Req Analysis";
        JobRequisition: Record "Job Requisition";
        Employee: Record Employee;
        JobApplicantQualification: Record "Job Applicant Qualification";
        EmployeeQualification: Record "Employee Qualification";
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAddress: Text;
        Recepients: List of [Text];
        Subject: Text;
        Body: Text;
        JobApplicantWorkExperience: Record "Job Applicant Work Experience";
        EmployeeWorkExperience: Record "Employee Work Experience";
    begin

        if Employee.Get(ProfileNo) then begin

            JobApplicantProfiles.Init;
            JobApplicantProfiles.TransferFields(Employee);
            JobApplicantProfiles."No." := ProfileNo;
            if not JobApplicantProfiles.Get(ProfileNo) then
                JobApplicantProfiles.Insert;



            EmployeeQualification.Reset();
            EmployeeQualification.SetRange("Employee No.", ProfileNo);
            if EmployeeQualification.FindSet then begin
                repeat
                    JobApplicantQualification.Init;
                    JobApplicantQualification.TransferFields(EmployeeQualification);
                    JobApplicantQualification.Insert;
                until EmployeeQualification.Next = 0;
            end;
        end;

        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("Job Application Nos");
        ApplicatinNo := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Job Application Nos", 0D, true);
        if JobApplicantProfiles.Get(ProfileNo) then begin

            JobApplications.Init;
            JobApplications.TransferFields(JobApplicantProfiles);
            JobApplications."No." := ApplicatinNo;
            JobApplications.Validate("Job Title");
            JobApplications."Job Application status" := JobApplications."Job Application status"::Application;
            JobApplications."Profile No" := ProfileNo;
            JobApplications."Requisition No" := RequisitionNo;
            if JobRequisition.Get(RequisitionNo) then
                JobApplications.Validate("Job Title", JobRequisition."Job Id");
            if JobApplications.Insert then begin
                Recepients.Add(JobApplicantProfiles."E-Mail");
                Subject := 'Job application';
                Body := 'Dear ' + Format(JobApplicantProfiles."Last Name") +
                      '<br><br>Thank you for your application for ' + Format(JobRequisition."Job Description") + ', reference number ' + Format(RequisitionNo) + '.' +
                      '<br><br>We are in the process of reviewing with full attention all applications to this vacancy.' +
                      '<br><br>Provided that your skills correspond with our requirements, a member of our team will contact you via e-mail or telephone.' +
                      '<br><br>In addition, we invite you to regularly search and apply for additional opportunities on our career site.' +
                      '<br><br>Thank you for your interest in ' + CompanyName
                      + RecruitmentMailFooter();
                IanSoftFactory.IanSendEmailWithoutAttachement(Recepients, Subject, Body);
            end;
        end;
        exit(ApplicatinNo);
    end;

    procedure IanValidateEmployeeRequirementEntries(JobApplication: Record "Job Applications"): Code[20]
    var

        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        ApplicatinNo: Code[20];
        JobApplicantProfiles: Record "Job Applicant Profiles";
        HRJobs: Record "HR Jobs";
        JobReqSpecifications: Record "Job Req. Specifications";
        HrJobReqAnalysis: Record "Hr Job App  Req Analysis";
        JobRequisition: Record "Job Requisition";
        Employee: Record "job applicant profiles";
        JobApplicantQualification: Record "Job Applicant Qualification";
        EmployeeQualification: Record "Employee Qualification";
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAddress: Text;
        Recepients: List of [Text];
        Subject: Text;
        Body: Text;
        JobApplicantWorkExperience: Record "Job Applicant Work Experience";
        EmployeeWorkExperience: Record "Employee Work Experience";
        ProfileNo: Code[20];
        RequisitionNo: Code[20];
        JobApplications: Record "Job Applications";
    begin
        JobApplications.Copy(JobApplication);
        ProfileNo := JobApplications."Profile No";
        RequisitionNo := JobApplications."Requisition No";
        if Employee.Get(ProfileNo) then begin

            // JobApplicantProfiles.Init;
            // JobApplicantProfiles.TransferFields(Employee);
            // JobApplicantProfiles."No." := ProfileNo;
            // if not JobApplicantProfiles.Get(ProfileNo) then
            //     JobApplicantProfiles.Insert;



            // EmployeeQualification.Reset();
            // EmployeeQualification.SetRange("Employee No.", ProfileNo);
            // if EmployeeQualification.FindSet then begin
            //     repeat
            //         JobApplicantQualification.Init;
            //         JobApplicantQualification.TransferFields(EmployeeQualification);
            //         JobApplicantQualification.Insert;
            //     until EmployeeQualification.Next = 0;
            // end;
        end;

        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("Job Application Nos");
        ApplicatinNo := JobApplications."No.";
        if JobApplicantProfiles.Get(ProfileNo) then begin
            JobApplications.TransferFields(JobApplicantProfiles);
            JobApplications."No." := ApplicatinNo;
            JobApplications.Validate("Job Title");
            JobApplications."Job Application status" := JobApplications."Job Application status"::Application;
            JobApplications."Profile No" := ProfileNo;
            JobApplications."Requisition No" := RequisitionNo;
            JobApplications.County := JobApplicantProfiles.County;
            JobApplications."Sub County" := JobApplicantProfiles."Sub County";
            JobApplications.Ethnicity := JobApplicantProfiles.Ethnicity;
            JobApplications."Mobile Phone No." := JobApplicantProfiles."Mobile Phone No.";
            if JobRequisition.Get(RequisitionNo) then
                JobApplications.Validate("Job Title", JobRequisition."Job Id");
            if JobApplications.Modify() then begin
                CopyProfileToJobApplication(JobApplications);

            end;
        end;
        exit(ApplicatinNo);
    end;

    Procedure AcknowledgeJobApplication(ApplicationNo: Code[20])
    var
        JobApplication: Record "Job Applications";
    begin
        If JobApplication.Get(ApplicationNo) then begin
            SendNotificationOnSubmitJobApplication(JobApplication);
        end;
    end;


    local Procedure SendNotificationOnSubmitJobApplication(JobApplications: Record "Job Applications")
    var
        Recepients: List of [Text];
        Subject: Text;
        Body: Text;
        JobApplicantProfiles: Record "Job Applicant Profiles";
        JobRequisition: Record "Job Requisition";
        IanSoftFactory: Codeunit IanSoftFactory;
        RequisitionNo: Code[20];
        ProfileNo: Code[20];
    BEGIN
        Clear(Recepients);
        ProfileNo := JobApplications."Profile No";
        RequisitionNo := JobApplications."Requisition No";
        if JobRequisition.Get(RequisitionNo) then
            if JobApplicantProfiles.Get(ProfileNo) then begin
                Recepients.Add(JobApplicantProfiles."E-Mail");
                Subject := 'Job application';
                Body := 'Dear ' + Format(JobApplicantProfiles."Last Name") +
                      '<br><br>Thank you for your application for ' + Format(JobRequisition."Job Description") + ', reference number ' + Format(RequisitionNo) + '.' +
                      '<br><br>We are in the process of reviewing with full attention all applications to this vacancy.' +
                      '<br><br>Provided that your skills correspond with our requirements, a member of our team will contact you via e-mail or telephone.' +
                      '<br><br>In addition, we invite you to regularly search and apply for additional opportunities on our career site.' +
                      '<br><br>Thank you for your interest in ' + CompanyName + RecruitmentMailFooter();
                IanSoftFactory.IanSendEmailWithoutAttachement(Recepients, Subject, Body);
            end;
    END;

    local procedure IanCheckIfApplicantMeetsAgeRequirement(RequisitionNo: Code[20]; ApplicantNo: Code[20]): Boolean
    var
        JobReqSpecifications: Record "Job Req. Specifications";
        JobApplicantQualification: Record "Job Applicant Qualification";
        JobApplications: Record "Job Applications";
        JobRequisition: Record "Job Requisition";
        QualificationCriteria: Record "Qualification Criteria";
    begin
        JobRequisition.Get(RequisitionNo);

        QualificationCriteria.Reset();
        QualificationCriteria.SetRange("Requisition No", RequisitionNo);
        QualificationCriteria.SetRange(Criteria, QualificationCriteria.Criteria::Age);
        if QualificationCriteria.FindFirst() then begin
            JobApplications.Reset();
            JobApplications.SetRange("No.", ApplicantNo);
            JobApplications.SetFilter("Birth Date", '%1..%2', QualificationCriteria."Start Date", QualificationCriteria."End Date");
            if JobApplications.FindFirst() then
                exit(true)
            else
                exit(false);
        end;
    end;

    local procedure IanCheckIfApplicantMeetsGenderRequirement(RequisitionNo: Code[20]; ApplicantNo: Code[20]): Boolean
    var
        JobReqSpecifications: Record "Job Req. Specifications";
        JobApplicantQualification: Record "Job Applicant Qualification";
        JobApplications: Record "Job Applications";
        JobRequisition: Record "Job Requisition";
        QualificationCriteria: Record "Qualification Criteria";
    begin
        JobRequisition.Get(RequisitionNo);

        QualificationCriteria.Reset();
        QualificationCriteria.SetRange("Requisition No", RequisitionNo);
        QualificationCriteria.SetRange(Criteria, QualificationCriteria.Criteria::Age);
        if QualificationCriteria.FindFirst() then begin
            JobApplications.Reset();
            JobApplications.SetRange("No.", ApplicantNo);
            JobApplications.SetFilter(Gender, '%1', QualificationCriteria.Gender);
            if JobApplications.FindFirst() then
                exit(true)
            else
                exit(false);
        end;
    end;

    local procedure IanCheckIfApplicantMeetsExperienceRequirement(RequisitionNo: Code[20]; ApplicantNo: Code[20]): Boolean
    var
        JobReqSpecifications: Record "Job Req. Specifications";
        JobApplicantQualification: Record "Job Applicant Qualification";
        JobApplications: Record "Job Applications";
        JobRequisition: Record "Job Requisition";
        QualificationCriteria: Record "Qualification Criteria";
    begin
        JobRequisition.Get(RequisitionNo);
        QualificationCriteria.Reset();
        QualificationCriteria.SetRange("Requisition No", RequisitionNo);
        QualificationCriteria.SetRange(Criteria, QualificationCriteria.Criteria::Experience);
        if QualificationCriteria.FindFirst() then begin
            if IanGetTotalWorkExperience(ApplicantNo) >= QualificationCriteria."Period in years" then
                exit(true)
            else
                exit(false);
        end;
    end;

    local procedure IanGetTotalWorkExperience(ApplicationNo: Code[20]): Decimal
    var
        JobApplicantWorkExperience: Record "Job Applicant Work Experience";
        StartDate: Date;
        EndDate: Date;
    begin
        JobApplicantWorkExperience.Reset();
        JobApplicantWorkExperience.SetRange("Job Application No", ApplicationNo);
        JobApplicantWorkExperience.SetFilter("Start Date", '<>%1', 0D);
        JobApplicantWorkExperience.SetCurrentKey("Start Date");
        JobApplicantWorkExperience.SetAscending("Start Date", true);
        if JobApplicantWorkExperience.FindFirst() then
            StartDate := JobApplicantWorkExperience."Start Date";

        JobApplicantWorkExperience.Reset();
        JobApplicantWorkExperience.SetRange("Job Application No", ApplicationNo);
        JobApplicantWorkExperience.SetFilter("End Date", '<>%1', 0D);
        JobApplicantWorkExperience.SetCurrentKey("End Date");
        JobApplicantWorkExperience.SetAscending("End Date", true);
        if JobApplicantWorkExperience.FindLast then
            EndDate := JobApplicantWorkExperience."End Date";

        JobApplicantWorkExperience.Reset();
        JobApplicantWorkExperience.SetRange("Job Application No", ApplicationNo);
        JobApplicantWorkExperience.SetFilter("End Date", '=%1', 0D);
        JobApplicantWorkExperience.SetRange("Currently Working Here", true);
        if JobApplicantWorkExperience.FindFirst() then
            EndDate := Today;

        exit((EndDate - StartDate) / 365);
    end;

    local procedure IanCheckIfApplicantMeetsSectorRequirements(RequisitionNo: Code[20]; ApplicantNo: Code[20]): Boolean
    var
        JobReqSpecifications: Record "Job Req. Specifications";
        JobApplicantQualification: Record "Job Applicant Work Experience";
        JobApplications: Record "Job Applications";
        JobRequisition: Record "Job Requisition";
        QualificationCriteria: Record "Qualification Criteria";
    begin

        QualificationCriteria.Reset();
        QualificationCriteria.SetRange("Requisition No", RequisitionNo);
        QualificationCriteria.SetRange(Criteria, QualificationCriteria.Criteria::Sector);
        if QualificationCriteria.FindFirst() then begin
            JobRequisition.Get(RequisitionNo);
            JobReqSpecifications.Reset();
            JobReqSpecifications.SetRange("Job Id", JobRequisition."Job Id");
            if JobReqSpecifications.FindSet then begin
                repeat
                    JobApplicantQualification.Reset();
                    JobApplicantQualification.SetRange("Job Application No", ApplicantNo);
                    JobApplicantQualification.SetRange(Sector, QualificationCriteria."Prefered Sector");
                    if JobApplicantQualification.FindFirst() then
                        exit(true);
                until JobReqSpecifications.Next = 0;
            end;
        end;
        exit(false);
    end;

    local procedure "*************************Employee Creation Functions********************"()
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnCreateEmployee(HrJobApplication: Record "Job Applications")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeCreateEmployee(HrJobApplication: Record "Job Applications")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnAfterCreateEmployee(HrJobApplication: Record "Job Applications")
    begin
    end;

    procedure CheckCandidatePassedDueDiligence(HrJobApplication: Record "Job Applications"): Boolean
    var
        DueDiligenceLines: Record "Due Diligence Lines";
        DueDiligenceLine: Record "Due Diligence Lines";
        JobRequisition: Record "Job Requisition";
    begin
        DueDiligenceLines.Reset();
        DueDiligenceLines.SetRange("Job Application No.", HrJobApplication."No.");
        DueDiligenceLines.SetRange(Status, DueDiligenceLines.Status::Passed);
        DueDiligenceLines.SetRange("Requisition No.", HrJobApplication."Requisition No");
        if not DueDiligenceLines.FindSet() then begin
            exit(false);
        end
        else
        exit(true);
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Job Application Management", 'IanOnCreateEmployee', '', true, true)]
    local procedure IanCreateEmployee(HrJobApplication: Record "Job Applications")
    var
        AssignedEmployeeNo: Code[40];
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAddress: Text;
        Recepients: list of [Text];
        Subject: Text;
        Body: Text;
        UserSetup: Record "User Setup";
        Employee: Record Employee;
        ExceedstwoThirdsTxt: Text[250];
    begin

        if HrJobApplication."Accept Offer Letter" = false then begin
            Error('Applicant must accept the offer letter before transferring employee details');
            exit;
        end;
        if not CheckCandidatePassedDueDiligence(HrJobApplication) then begin
            Error('Candidate %1 has not passed due diligence', HrJobApplication."Full Name");
            exit;
        end;
        // CheckGenderBeforeTransferEmployeeDetails(HrJobApplication, ExceedstwoThirdsTxt);
        // if ExceedstwoThirdsTxt <> '' then begin
        //     Error(ExceedstwoThirdsTxt);
        //     exit;
        // end;
        AssignedEmployeeNo := IanTransferEmployeeDetails(HrJobApplication);
        IanTransaferHobbies(HrJobApplication, AssignedEmployeeNo);
        IanTransferEducationQualification(HrJobApplication, AssignedEmployeeNo);
        IanTransferLanguages(HrJobApplication, AssignedEmployeeNo);
        IanTransferRefereeDetails(HrJobApplication, AssignedEmployeeNo);
        IanTransferWorkExperienceDetails(HrJobApplication, AssignedEmployeeNo);
        Subject := 'Recruitment';
        UserSetup.Reset();
        UserSetup.SetRange("Job Req Notification", true);
        if UserSetup.FindSet then begin
            repeat
                Employee.Get(UserSetup."Employee No.");
                Recepients.add(Employee."Company E-Mail");
                Body := 'Dear ' + Employee."First Name" +
                       '<br><br>This is to inform you that the candidate by the name ' + Format(HrJobApplication."Full Name") +
                       'has been employed<br<br>Kindly log in to Business Central to complete their details' +
                       '<br><br>Regards<br>Human Resources Mgt';
                IanSoftFactory.IanSendEmailWithoutAttachement(Recepients, Subject, Body);
            until UserSetup.Next = 0;
        end;
    end;
    local Procedure CheckGenderBeforeTransferEmployeeDetails(HrJobApplication: Record "Job Applications";var ExceedstwoThirdsTxt:Text): Boolean
    var
      Emp: Record Employee;
    GenderCount: Integer;
    TotalEmployees: Integer;
    Genders: Enum "Employee Gender";
    Gendersb: Enum "Employee Gender";
    Gender:Text;
    ApplicantGender:Text;
    ExceedstwoThirdLabel: Label '%1 Employees are %2  which is more than 2/3 of the total employees (%3) ';
    begin
        ExceedstwoThirdsTxt := '';
         Emp.Reset();
        Emp.SetRange(Status, Emp.Status::Active);
        if Emp.FindSet() then
        TotalEmployees := Emp.Count()+1;
        foreach gender in Genders.Names do begin
            Gendersb := GetGenderEnumValue(gender);
            Emp.Reset();
            Emp.SetRange(Status, Emp.Status::Active);
            Emp.SetFilter(Gender,'=%1',Gendersb);
            if Emp.FindSet() then begin
                GenderCount := Emp.Count();
                if ApplicantGender = gender then
                 GenderCount := GenderCount + 1;
                if GenderCount >= (TotalEmployees * 2 / 3) then begin
                   ExceedstwoThirdsTxt := StrSubstNo(ExceedstwoThirdLabel,gender,GenderCount,TotalEmployees);
                   exit(true);
                end;
            end;
        end;
    end;
     Procedure GetGenderEnumValue(GenderText:Text)EmpGender:Enum "Employee Gender"
        begin
            case GenderText of
            'Male':
            exit(EmpGender::Male);
            'Female':
            exit(EmpGender::Female);
            else
            exit(EmpGender::" ");
            end;
        end;

    local procedure IanTransferEmployeeDetails(HrJobApplication: Record "Job Applications"): Code[40]
    var
        HumanResourcesSetup: Record "Human Resources Setup";
        Employee: Record Employee;
        NoSeriesManagement: Codeunit "No. Series";
        NewEmployeeNo: Code[40];
        JobRequisition: Record "Job Requisition";
    begin
        IanOnBeforeCreateEmployee(HrJobApplication);
        Employee.Init;
        HumanResourcesSetup.Get;
        HumanResourcesSetup.TestField("New Employee Nos.");
        NewEmployeeNo := NoSeriesManagement.GetNextNo(HumanResourcesSetup."New Employee Nos.", Today, true);
        Employee.TransferFields(HrJobApplication);
        Employee."Employee Status" := Employee."Employee Status"::New;
        Employee."No." := NewEmployeeNo;
        if JobRequisition.Get(HrJobApplication."Requisition No") then begin
            if JobRequisition."Employment Type" in [JobRequisition."Employment Type"::Contract] then begin
                JobRequisition.TestField("Contract Period");
                Employee."End of Contract Date" := CalcDate(JobRequisition."Contract Period", Today);
            end;
            Employee."End of Probation Period" := CalcDate(JobRequisition."Probation Period", Today);
            Employee."Global Dimension 1 Code" := JobRequisition."Global Dimension 1 Code";
            Employee."Global Dimension 2 Code" := JobRequisition."Global Dimension 2 Code";
            Employee.Validate(Grade, JobRequisition.Grade);
            Employee.Validate(Pointer, JobRequisition.Pointer);
        end;
        if Employee.Insert then begin
            Employee.Validate("Global Dimension 1 Code");
            Employee.Validate("Global Dimension 2 Code");
        end;
        IanOnAfterCreateEmployee(HrJobApplication);
        exit(NewEmployeeNo);
    end;

    local procedure IanTransferRefereeDetails(HrJobApplication: Record "Job Applications"; NewEmployeeNo: Code[40])
    var
        JobApplicantReferees: Record "Job Application Referees";
        EmployeeReferees: Record "Employee Referees";
    begin

        JobApplicantReferees.Reset();
        JobApplicantReferees.SetRange("Application No", HrJobApplication."No.");
        if JobApplicantReferees.FindSet(true) then begin
            repeat
                EmployeeReferees.TransferFields(JobApplicantReferees);
                EmployeeReferees."Employee No" := NewEmployeeNo;
                EmployeeReferees.Insert;
            until JobApplicantReferees.Next = 0;
        end;
    end;

    local procedure IanTransferWorkExperienceDetails(HrJobApplication: Record "Job Applications"; NewEmployeeNo: Code[40])
    var
        JobApplicantWorkExperience: Record "Job Applicant Work Experience";
        EmployeeWorkExperience: Record "Employee Work Experience";
    begin


        JobApplicantWorkExperience.Reset();
        JobApplicantWorkExperience.SetRange("Job Application No", HrJobApplication."Profile No");
        if JobApplicantWorkExperience.FindSet(true) then begin
            repeat
                EmployeeWorkExperience.Init;
                EmployeeWorkExperience.Position := JobApplicantWorkExperience.Position;
                EmployeeWorkExperience."Employee No" := NewEmployeeNo;
                EmployeeWorkExperience.Institution := JobApplicantWorkExperience.Institution;
                EmployeeWorkExperience."Job Responsibility" := JobApplicantWorkExperience."Job Responsibility";
                EmployeeWorkExperience."Start Date" := JobApplicantWorkExperience."Start Date";
                EmployeeWorkExperience."End Date" := JobApplicantWorkExperience."End Date";
                EmployeeWorkExperience."Current Job" := JobApplicantWorkExperience."Currently Working Here";
                EmployeeWorkExperience.Position := JobApplicantWorkExperience.Position;
                EmployeeWorkExperience.Insert;
            until JobApplicantWorkExperience.Next = 0;
        end;
    end;

    local procedure IanTransferLanguages(HrJobApplication: Record "Job Applications"; NewEmployeeNo: Code[40])
    var
        JobApplicantLanguages: Record "Job Applicant Languages";
        EmployeeLanguages: Record "Employee Languages";
    begin

        JobApplicantLanguages.Reset();
        JobApplicantLanguages.SetRange("Profile No", HrJobApplication."No.");
        if JobApplicantLanguages.FindSet(true) then begin
            repeat
                EmployeeLanguages.TransferFields(JobApplicantLanguages);
                EmployeeLanguages."Employee No" := NewEmployeeNo;
                EmployeeLanguages.Insert;
            until JobApplicantLanguages.Next = 0;
        end;
    end;

    local procedure IanTransaferHobbies(HrJobApplication: Record "Job Applications"; NewEmployeeNo: Code[40])
    var
        EmployeeHobbies: Record "Employee Hobbies";
        JobApplicantHobbies: Record "Job Applicant Hobbies";
    begin

        JobApplicantHobbies.Reset();
        JobApplicantHobbies.SetRange("Job Application No", HrJobApplication."No.");
        if JobApplicantHobbies.FindSet(true) then begin
            repeat
                EmployeeHobbies.TransferFields(JobApplicantHobbies);
                EmployeeHobbies."Employee No" := NewEmployeeNo;
                EmployeeHobbies.Insert;
            until JobApplicantHobbies.Next = 0;
        end;
    end;

    local procedure IanTransferEducationQualification(HrJobApplication: Record "Job Applications"; NewEmployeeNo: Code[40])
    var
        JobApplicantQualification: Record "Job Applicant Qualification";
        EmployeeQualification: Record "Employee Qualification";
    begin
        JobApplicantQualification.Reset();
        JobApplicantQualification.SetRange("Job Applicant No", HrJobApplication."Profile No");
        JobApplicantQualification.SetRange(Nature, JobApplicantQualification.Nature::Academic);
        if JobApplicantQualification.FindSet(true) then begin
            repeat
                EmployeeQualification.Init;
                EmployeeQualification."Qualification Code" := '';//'Q007');
                EmployeeQualification."Employee No." := NewEmployeeNo;
                EmployeeQualification."From Date" := JobApplicantQualification."From Date";
                EmployeeQualification."To Date" := JobApplicantQualification."To Date";
                EmployeeQualification.Level := JobApplicantQualification.Level;
                EmployeeQualification."Level/Examiner Description" := JobApplicantQualification."Professional Examiner";
                EmployeeQualification.Description := JobApplicantQualification."Academic Qualification";
                EmployeeQualification."Institution/Company" := JobApplicantQualification.Institution;
                EmployeeQualification."Academic Qualification" := JobApplicantQualification."Academic Qualification";
                EmployeeQualification."Sector" := JobApplicantQualification.Sector;
                EmployeeQualification."Nature" := JobApplicantQualification.Nature;
                EmployeeQualification."Professional Examiner" := JobApplicantQualification."Professional Examiner";
                EmployeeQualification.Attainment := JobApplicantQualification.Attainment;
                EmployeeQualification.Insert;
            until JobApplicantQualification.Next = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Job Application Management", 'IanOnAfterCreateEmployee', '', false, false)]
    local procedure IanChangeStatusOfApplicantToEmployed(HrJobApplication: Record "Job Applications")
    begin
        HrJobApplication."Job Application status" := HrJobApplication."Job Application status"::Employed;
        HrJobApplication.Modify(true);
    end;

    local procedure "*********************Shortlisting Functions*******************"()
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnShortlistCandidate(HrJobApplication: Record "Job Applications")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeShortlistCandidate(HrJobApplication: Record "Job Applications")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnAfterShortlistCandidate(HrJobApplication: Record "Job Applications")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Job Application Management", 'IanOnShortlistCandidate', '', false, false)]
    local procedure IanShortListCandidate(HrJobApplication: Record "Job Applications")
    begin

        //IanOnBeforeShortlistCandidate(HrJobApplication);
        HrJobApplication.CalcFields("No of Shortlist", "No Of Rejection");
        if HrJobApplication."No Of Rejection" > HrJobApplication."No of Shortlist" then
            Error('You cannot shortlist this candidate as more committee members did not prefer them');

        HrJobApplication.Validate("Job Application status", HrJobApplication."Job Application status"::Shortlisted);
        HrJobApplication.Modify(true);


        //IanOnAfterShortlistCandidate(HrJobApplication);
    end;

    //[Scope('Personalization')]
    procedure IanShortListEntry(ApplicantNo: Code[20]; MemberNo: Code[20]; Preference: Code[300])
    var
        ShortlistMemberEntries: Record "Shortlist Member Entries";
    begin
        ShortlistMemberEntries.Reset();
        ShortlistMemberEntries.SetRange("Member No", MemberNo);
        ShortlistMemberEntries.SetRange("Application No", ApplicantNo);
        if ShortlistMemberEntries.FindFirst() then begin
            ShortlistMemberEntries.Status := ShortlistMemberEntries.Status::Shortlisted;
            ShortlistMemberEntries.Preference := Preference;
            ShortlistMemberEntries.Modify;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", IanOnAfterReleaseShortlistingCommittee, '', false,false)]
    local procedure GenerateShortlistEntry(ShortListingCommittee: Record "ShortListing Committee")
    begin
     //   IanGenerateShortListEntry(ShortListingCommittee);
    end;

    procedure IanGenerateShortListEntry(ShortListingCommittee: Record "ShortListing Committee")
    var
        ShortlistMemberEntries: Record "Shortlist Member Entries";
        ShortlistMembers: Record "Shortlisting Members";
        JobApplications: Record "Job Applications";
        ProgressWindow: Dialog;
        Employee: Record Employee;
        IansoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAddress: Text;
        Recipient: list of [Text];
        Subject: Text;
        Body: Text;
    begin
        ShortListingCommittee.TestField("Requisition No");
        if ShortListingCommittee."Approval Status" <> ShortListingCommittee."Approval Status"::Approved then
            Error('You cannot generate shortlist entries for a committee that has not been approved');
        ShortlistMemberEntries.Reset();
        ShortlistMemberEntries.SetRange("Shortlist No", ShortListingCommittee.No);
        ShortlistMemberEntries.SetRange(Status, ShortlistMemberEntries.Status::New);
        if ShortlistMemberEntries.FindSet then
            ShortlistMemberEntries.DeleteAll;

        ShortlistMembers.Reset();
        ShortlistMembers.SetRange("ShortList No", ShortListingCommittee.No);
        ShortlistMembers.SetFilter("Commitee No", '<>%1', '');
        if ShortlistMembers.FindFirst() then begin
            ProgressWindow.Open('Processing for #1########### : Applicant Name #2################');
            repeat
                ProgressWindow.Update(1, ShortlistMembers."Employee Name");
                JobApplications.Reset();
                JobApplications.SetRange("Requisition No", ShortListingCommittee."Requisition No");
                JobApplications.SetRange("Job Application status", JobApplications."Job Application status"::Submited);
                if JobApplications.FindSet then begin
                    repeat
                        ProgressWindow.Update(2, JobApplications."Full Name");
                        ShortlistMemberEntries.Init;
                        ShortlistMemberEntries."Application No" := JobApplications."No.";
                        ShortlistMemberEntries."Profile No" := JobApplications."Profile No";
                        ShortlistMemberEntries."Member No" := ShortlistMembers."Commitee No";
                        ShortlistMemberEntries."Member Name" := ShortlistMembers."Employee Name";
                        ShortlistMemberEntries."Applicant Name" := JobApplications."Full Name";
                        ShortlistMemberEntries."Position Description" := JobApplications."Job Description";
                        ShortlistMemberEntries."Shortlist No" := ShortListingCommittee.No;
                        ShortlistMemberEntries.Status := ShortlistMemberEntries.Status::New;
                        ShortlistMemberEntries.Insert;
                    until JobApplications.Next = 0;
                end;
                ShortlistMembers."Invite Status" := ShortlistMembers."Invite Status"::"In Progress";
                if ShortlistMembers.Modify then begin
                    Employee.Get(ShortlistMembers."Commitee No");
                    Clear(Recipient);
                    if Employee."Company E-Mail" <> '' then
                    Recipient.Add(Employee."Company E-Mail");
                    Subject := 'Interviewing Process';
                    Body := 'Dear ' + Format(Employee."Last Name") +
                          '<br><br>This is to notify you that you have been selected as a shortlisting committee member for employee requisition for postion ' +
                          Format(ShortListingCommittee."Job Description") + ' <br>Kindly log in to your ESS to complete the process ' +
                          '<br><br>Regards<br>Human Resources';
                    if Recipient.Count > 0 then
                    IansoftFactory.IanSendEmailWithoutAttachement(Recipient, Subject, Body);
                end;
            until ShortlistMembers.Next = 0;
            ProgressWindow.Close;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanRejectListEntry(ApplicantNo: Code[20]; MemberNo: Code[20]; rejectionComment: Text[600])
    var
        ShortlistMemberEntries: Record "Shortlist Member Entries";
    begin

        ShortlistMemberEntries.Reset();
        ShortlistMemberEntries.SetRange("Member No", MemberNo);
        ShortlistMemberEntries.SetRange("Application No", ApplicantNo);
        if ShortlistMemberEntries.FindFirst() then begin
            //  ShortlistMemberEntries.TESTFIELD("Rejection Comments");
            ShortlistMemberEntries."Rejection Comments" := rejectionComment;
            ShortlistMemberEntries.Status := ShortlistMemberEntries.Status::"Not Shortlisted";
            ShortlistMemberEntries.Modify;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSubmitAssesment(ShortListNo: Code[20]; MemberNo: Code[20])
    var
        ShortlistMember: Record "Shortlisting Members";
        ShortlistMemberEntries: Record "Shortlist Member Entries";
    begin
        ShortlistMemberEntries.Reset();
        ShortlistMemberEntries.SetRange("Shortlist No", ShortListNo);
        ShortlistMemberEntries.SetRange("Member No", MemberNo);
        if ShortlistMemberEntries.FindSet then begin
            repeat
                if ShortlistMemberEntries.Status in [ShortlistMemberEntries.Status::Shortlisted] then
                    if ShortlistMemberEntries.Preference = '' then
                        Error('You have to specify the preference for [%1]', ShortlistMemberEntries."Applicant Name");
                if ShortlistMemberEntries.Status in [ShortlistMemberEntries.Status::New] then
                    Error('You have not assesed applicant [%1]', ShortlistMemberEntries."Applicant Name");
            until ShortlistMemberEntries.Next = 0;
        end;

        ShortlistMember.Reset();
        ShortlistMember.SetRange("Commitee No", MemberNo);
        ShortlistMember.SetRange("ShortList No", ShortListNo);
        if ShortlistMember.FindFirst() then begin
            ShortlistMember."Invite Status" := ShortlistMember."Invite Status"::Submitted;
            ShortlistMember.Modify;
        end;
    end;

    // procedure IanCloseShortlistProcess(ShortListingCommittee: Record "ShortListing Committee")
    // var
    //     ShortlistingMembers: Record "Shortlisting Members";
    // begin
    //     IanCalculateShortlistEntries(ShortListingCommittee."Requisition No");
    //     ShortListingCommittee.Status := ShortListingCommittee.Status::Closed;
    //     if ShortListingCommittee.Modify then begin
    //         Message('Process Successfuly closed');
    //     end;
    // end;

    procedure IanCalculateShortlistEntries(RequisitionNo: Code[20])
    var
        JobApplications: Record "Job Applications";
        ShortlistMemberEntries: Record "Shortlist Member Entries";
        ShortListingCommittee: Record "ShortListing Committee";
    begin
        JobApplications.Reset();
        JobApplications.SetRange("Requisition No", RequisitionNo);
        if JobApplications.FindSet then begin
            repeat
                ShortListingCommittee.Reset();
                ShortListingCommittee.SetRange("Requisition No", RequisitionNo);
                if ShortListingCommittee.FindFirst() then begin
                    JobApplications.CalcFields("No of Shortlist", "No Of Rejection");
                    if JobApplications."No of Shortlist" >= ShortListingCommittee."Pass Mark" then
                        JobApplications."Job Application status" := JobApplications."Job Application status"::Shortlisted
                    ELSE begin
                        JobApplications."Job Application status" := JobApplications."Job Application status"::Unsuccessful;
                        JobApplications."Unsuccessful Reason" := 'Shortlisting';
                    end;

                end;
                JobApplications.Modify(true);
            until JobApplications.Next = 0;
        end;
    end;

    local procedure "********************Interview Functions*************"()
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnSendInterviewInvitation(JobInterview: Record "Job Interview"; HrJobApplication: Record "Job Applications"; ApplicantsToInviteForInt: Record "Applicants To Invite For Int.")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeSendInterviewInvitation(JobInterview: Record "Job Interview"; HrJobApplication: Record "Job Applications")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnAfterSendInterviewInviation(JobInterview: Record "Job Interview"; HrJobApplication: Record "Job Applications")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Job Application Management", 'IanOnSendInterviewInvitation', '', false, false)]
    local procedure IanSendInterviewInvitation(JobInterview: Record "Job Interview"; HrJobApplication: Record "Job Applications"; ApplicantsToInviteForInt: Record "Applicants To Invite For Int.")
    var
        JobApplicantQualification: Record "Job Applicant Qualification";
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAddress: Text;
        Recepients: list of [Text];
        Subject: Text;
        Body: Text;
        VenueText: Text;
    begin

        IanOnBeforeSendInterviewInvitation(JobInterview, HrJobApplication);
        VenueText := '';
        if JobInterview."Interview Venue Type" = JobInterview."Interview Venue Type"::Physical then
            VenueText := '<br><br>Venue: ' + JobInterview."Interview Venue" + ' '
        else
            VenueText := '<br><br>Link: ' + JobInterview."Interview Venue" + ' ';
        Recepients.Add(HrJobApplication."E-Mail");
        Subject := 'Interview Invitation';
        Body := 'Dear ' + Format(HrJobApplication."First Name") + ' ,' +
              '<br><br>Thank you for applying for the position of <b>' + Format(HrJobApplication."Job Description") + '</b> with the <b>' +CompanyName+
              '</b> We are pleased to inform you that you application was successful.' +
              '<br><br>We hereby invite you for an  interview session which will take place as per the below schedule:' +
              '<br><br>Type: ' + Format(JobInterview."Interview Venue Type") + ' ' + VenueText +
              '<br><br> Day: ' + Format(ApplicantsToInviteForInt."Interview Date") +
              '<br><br>Time:' + Format(ApplicantsToInviteForInt."From Time") + '-' + Format(ApplicantsToInviteForInt."To Time") + ' (EAT)' +
              '<br><br>The interview will be an opportunity to get to know you more and to add context to the skills and experience listed on your resume.' +
              '<br><br>Please acknowledge receipt of this email and confirm on availability. ' +
              '<br><br>We look forward to hearing from you.<br><br' +
              RecruitmentMailFooter();
              ApplicantsToInviteForInt."Invitation Status" := ApplicantsToInviteForInt."Invitation Status"::Sent;
              ApplicantsToInviteForInt.Modify(true);
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepients, Subject, Body);

        IanOnAfterSendInterviewInviation(JobInterview, HrJobApplication);
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Job Application Management", 'IanOnAfterSendInterviewInviation', '', false, false)]
    local procedure IanChangeStatusofAPplicantToInterview(JobInterview: Record "Job Interview"; HrJobApplication: Record "Job Applications")
    begin
        HrJobApplication."Job Application status" := HrJobApplication."Job Application status"::Interview;
        HrJobApplication.Modify(true);
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents",IanOnAfterReleaseInterviewingCommittee, '', false,false)]
    // local procedure GenerateInterviewEntry(InterviewingCommittee: Record "Interviewing Committee")
    // begin
    //     //IanGenerateInterviewListEntry(InterviewingCommittee);
    // end;

    procedure IanGenerateInterviewListEntry(ShortListingCommittee: Record "Interviewing Committee")
    var
        ShortlistMemberEntries: array[2] of Record "Interview Member Entries";
        ShortlistMembers: Record "Interviewing Members";
        JobApplications: Record "Job Applications";
        ProgressWindow: Dialog;
        RequistionQuestions: Record "Requisition Questions";
        Employee: Record Employee;
        IansoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAddress: Text;
        Recipient: List of [Text];
        Subject: Text;
        Body: Text;
        MemberApplicantEntries: Record "Member Applicant Entries";
    begin
        ShortlistMemberEntries[1].Reset();
        ShortlistMemberEntries[1].SetRange("Interview No", ShortListingCommittee.No);
        ShortlistMemberEntries[1].SetRange(Status, ShortlistMemberEntries[1].Status::New);
        if ShortlistMemberEntries[1].FindSet then
            ShortlistMemberEntries[1].DeleteAll;

        ShortlistMembers.Reset();
        ShortlistMembers.SetRange("Interview No", ShortListingCommittee.No);
        ShortlistMembers.SetFilter("Commitee No", '<>%1', '');
        if ShortlistMembers.FindFirst() then begin
            repeat
                JobApplications.Reset();
                JobApplications.SetRange("Requisition No", ShortListingCommittee."Requisition No");
                JobApplications.SetRange("Job Application status", JobApplications."Job Application status"::Interview);
                if JobApplications.FindSet then begin
                    repeat
                        MemberApplicantEntries.Init;
                        MemberApplicantEntries."Application No" := JobApplications."No.";
                        MemberApplicantEntries."Applicant Name" := JobApplications."Full Name";
                        MemberApplicantEntries."Member No" := ShortlistMembers."Commitee No";
                        MemberApplicantEntries."Interview No" := ShortListingCommittee.No;
                        MemberApplicantEntries."Profile No" := JobApplications."Profile No";
                        MemberApplicantEntries.Insert;
                    until JobApplications.Next = 0;
                end;
            until ShortlistMembers.Next = 0;
        end;

        ShortlistMembers.Reset();
        ShortlistMembers.SetRange("Interview No", ShortListingCommittee.No);
        ShortlistMembers.SetFilter("Commitee No", '<>%1', '');
        if ShortlistMembers.FindFirst() then begin
            ProgressWindow.Open('Processing for #1########### : Applicant Name #2################');
            repeat
                ProgressWindow.Update(1, ShortlistMembers."Employee Name");
                RequistionQuestions.Reset();
                RequistionQuestions.SetRange("Requisition No", ShortListingCommittee."Requisition No");
                if RequistionQuestions.FindSet then begin
                    repeat
                        JobApplications.Reset();
                        JobApplications.SetRange("Requisition No", ShortListingCommittee."Requisition No");
                        JobApplications.SetRange("Job Application status", JobApplications."Job Application status"::Interview);
                        if JobApplications.FindSet then begin
                            repeat
                                ProgressWindow.Update(2, JobApplications."Full Name");
                                ShortlistMemberEntries[1].Init;
                                ShortlistMemberEntries[2].Reset();
                                if not ShortlistMemberEntries[2].FindLast then
                                    ShortlistMemberEntries[1]."Line No" := 1
                                else
                                    ShortlistMemberEntries[1]."Line No" := ShortlistMemberEntries[2]."Line No" + 1;
                                ShortlistMemberEntries[1]."Application No" := JobApplications."No.";
                                ShortlistMemberEntries[1]."Profile No" := JobApplications."Profile No";
                                ShortlistMemberEntries[1]."Member No" := ShortlistMembers."Commitee No";
                                ShortlistMemberEntries[1]."Member Name" := ShortlistMembers."Employee Name";
                                ShortlistMemberEntries[1]."Applicant Name" := JobApplications."Full Name";
                                ShortlistMemberEntries[1]."Position Description" := JobApplications."Job Description";
                                ShortlistMemberEntries[1]."Interview No" := ShortListingCommittee.No;
                                ShortlistMemberEntries[1].Question := RequistionQuestions.Question;
                                ShortlistMemberEntries[1]."Maximum Score" := RequistionQuestions.Weight;
                                ShortlistMemberEntries[1].Status := ShortlistMemberEntries[1].Status::New;
                                ShortlistMemberEntries[1].Insert;
                            until JobApplications.Next = 0;
                        end;
                    until RequistionQuestions.Next = 0;
                end;
                ShortlistMembers.Status := ShortlistMembers.Status::"In Progress";
                if ShortlistMembers.Modify then begin
                    Employee.Get(ShortlistMembers."Commitee No");
                    Recipient.add(Employee."Company E-Mail");
                    Subject := 'Shortlisting Process';
                    Body := 'Dear ' + Format(Employee."Last Name") +
                          '<br><br>This is to notify you that you have been selected as a interviewing committee member for employee requisition for postion ' +
                          Format(ShortListingCommittee."Job Description") + ' <br>Kindly log in to your ESS and complete the process ' +
                          '<br><br>Regards<br>Human Resources';
                    IansoftFactory.IanSendEmailWithoutAttachement(Recipient, Subject, Body);
                end;
            until ShortlistMembers.Next = 0;
            ProgressWindow.Close;
        end;
    end;

    //[Scope('Personalization')]
    procedure IanSubmitInterviewAssesment(ShortListNo: Code[20]; MemberNo: Code[20])
    var
        ShortlistMember: Record "Interviewing Members";
        InterviewMemberEntries: Record "Interview Member Entries";
    begin

        InterviewMemberEntries.Reset();
        InterviewMemberEntries.SetRange("Interview No", ShortListNo);
        InterviewMemberEntries.SetRange("Member No", MemberNo);
        if InterviewMemberEntries.FindSet then begin
            repeat
                if InterviewMemberEntries.Score = 0 then
                    Error('You have not assesed applicant [%1] on quiz [%2]', InterviewMemberEntries."Applicant Name", InterviewMemberEntries.Question);
                if InterviewMemberEntries."Overall Comments" = '' then
                    Error('You have input any comment for applicant [%1] on quiz [%2]', InterviewMemberEntries."Applicant Name", InterviewMemberEntries.Question);
            until InterviewMemberEntries.Next = 0;
        end;



        ShortlistMember.Reset();
        ShortlistMember.SetRange("Commitee No", MemberNo);
        ShortlistMember.SetRange("Interview No", ShortListNo);
        if ShortlistMember.FindFirst() then begin
            ShortlistMember.Status := ShortlistMember.Status::Submited;
            ShortlistMember.Modify;
        end;
    end;

    procedure IanCalculateScores(ShortListingCommittee: Record "Interviewing Committee")
    var
        ShortlistMemberEntries: Record "Interview Member Entries";
        JobApplications: Record "Job Applications";
        ShortListingMembers: Record "Interviewing Members";
        NoofCommiteeMembers: Integer;
        TotalScore: Decimal;
        AverageScore: Decimal;
        RequisitionQuestions: Record "Requisition Questions";
        NoOfQuestions: Integer;
        ProgressWindow: Dialog;
    begin
        ShortListingMembers.Reset();
        ShortListingMembers.SetRange("Interview No", ShortListingCommittee.No);
        ShortListingMembers.SetFilter("Commitee No", '<>%1', '');
        if ShortListingMembers.FindSet then
            NoofCommiteeMembers := ShortListingMembers.Count;

        RequisitionQuestions.Reset();
        RequisitionQuestions.SetRange("Requisition No", ShortListingCommittee."Requisition No");
        if RequisitionQuestions.FindSet then
            NoOfQuestions := RequisitionQuestions.Count;

        JobApplications.Reset();
        JobApplications.SetRange("Job Application status", JobApplications."Job Application status"::Interview);
        JobApplications.SetRange("Requisition No", ShortListingCommittee."Requisition No");
        if JobApplications.FindSet then begin
            ProgressWindow.Open('Processing for : #1############### \ committee Name : #2################');
            repeat
                ProgressWindow.Update(1, JobApplications."Full Name");
                TotalScore := 0;
                ShortlistMemberEntries.Reset();
                ShortlistMemberEntries.SetRange("Application No", JobApplications."No.");
                if ShortlistMemberEntries.FindSet then begin
                    repeat
                        //ShortlistMemberEntries.Validate(Rating);
                        ProgressWindow.Update(2, ShortlistMemberEntries."Member Name");
                        TotalScore += ShortlistMemberEntries.Score;
                    until ShortlistMemberEntries.Next = 0;
                end;
                JobApplications.Score := TotalScore / NoofCommiteeMembers;/// NoOfQuestions;
                JobApplications.Modify;
            until JobApplications.Next = 0;
            ProgressWindow.Close();
        end;
        //Message(Format(TotalScore)+ Format(NoofCommiteeMembers));
    end;

    procedure IanCloseInterviewtProcess(InterviewingCommittee: Record "Interviewing Committee")
    var
        ShortlistingMembers: Record "Shortlisting Members";
    begin
        InterviewingCommittee.Status := InterviewingCommittee.Status::Closed;
        if InterviewingCommittee.Modify then begin
            Message('Process Successfuly closed');
        end;
    end;

    procedure IanCopyCommittee(RequisitionNo: Code[20]; InterviewCommiteeNo: Code[20])
    var
        ShortlistMember: Record "Shortlisting Members";
        ShortListingCommittee: Record "ShortListing Committee";
        InterviewMember: Record "Interviewing Members";
    begin
        ShortListingCommittee.Reset();
        ShortListingCommittee.SetRange("Requisition No", RequisitionNo);
        if ShortListingCommittee.FindFirst() then begin
            ShortlistMember.Reset();
            ShortlistMember.SetRange("ShortList No", ShortListingCommittee.No);
            if ShortlistMember.FindSet then begin
                repeat
                    InterviewMember.Init;
                    InterviewMember.TransferFields(ShortlistMember);
                    InterviewMember."Interview No" := InterviewCommiteeNo;
                    InterviewMember.Status := InterviewMember.Status::New;
                    InterviewMember.Insert;
                until ShortlistMember.Next = 0;
            end;
        end;
    end;

    local procedure "********************Send Regret Letter*************"()
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnSendRegretLetter(HrJobApplication: Record "Job Applications")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeSendRegretLetter(HrJobApplication: Record "Job Applications")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnAfterSendRegretLetter(HrJobApplication: Record "Job Applications")
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Job Application Management", 'IanOnSendRegretLetter', '', false, false)]
    local procedure IanSendRegretLetter(HrJobApplication: Record "Job Applications")
    var
        JobApplicantQualification: Record "Job Applicant Qualification";
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAddress: Text;
        Recepients: list of [Text];
        Subject: Text;
        Body: Text;
        AttachhementPath: Text;
    begin
        IanOnBeforeSendRegretLetter(HrJobApplication);
        Recepients.Add(HrJobApplication."E-Mail");
        Subject := 'Regret Notice';
        Body := 'Dear ' + Format(HrJobApplication."First Name") + ',' +
              '<br><br>Following our recent interview with you on the ' +
              Format(HrJobApplication."Job Description") + ', we take this opportunity to sincerely thank you for your time and attendance.' +
              'We indeed enjoyed interacting with you and learning from you.' +
              '<br><br>You came across very strongly and no doubt that the panel saw great potential in you. ' +
              'However having fully considered your application, we regret to inform you that we have decided not to progress it any further.' +
              '<br><br>We take this opportunity to sincerely thank you once again for your interest in working with '+CompanyName+' and wish you every success in your future endeavors.' +
                RecruitmentMailFooter();
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepients, Subject, Body);

        IanOnAfterSendRegretLetter(HrJobApplication);
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Job Application Management", 'IanOnAfterSendRegretLetter', '', false, false)]
    local procedure IanChangeStatusOfApplicantToRegeretLetter(HrJobApplication: Record "Job Applications")
    begin
        HrJobApplication."Job Application status" := HrJobApplication."Job Application status"::"Regret Letter";
        HrJobApplication.Modify(true);
    end;

    local procedure "********************Send offer Letter*************"()
    begin
    end;

    [IntegrationEvent(false, false)]
    procedure IanOnSendOfferLetter(HrJobApplication: Record "Job Applications")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnBeforeSendOfferLetter(HrJobApplication: Record "Job Applications")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure IanOnAfterSendOfferLetter(HrJobApplication: Record "Job Applications")
    begin
    end;

    procedure IanSendOfferLetter(HrJobApplication: Record "Job Applications")
    var
        JobApplicantQualification: Record "Job Applicant Qualification";
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAddress: Text;
        Recepients: list of [Text];
        Subject: Text;
        Body: Text;
        AttachhementPath: Text;
        AttachementFilePaths: Record "Attachement File Paths";
        OfferLetter: Report "Offer Letter";
        FileName: Text;
        PortalReports: Codeunit "Portal Reports";
        OfferLetterShortTerm: Report "Offer Letter- Short Term";
        JobRequisition: Record "Job Requisition";
        EmploymentContract: Record "Employment Contract";
        JobApplications: Record "Job Applications";
        AttachmentType: Option PDF,Excel,Word;
        Inst: InStream;
        DocStream: InStream;
        TempBlob: Codeunit "Temp Blob";
        Mail: Codeunit "Email Message";
        Email: Codeunit Email;
        Outs: OutStream;
        RecRef: RecordRef;
        fref: FieldRef;
    begin

        IanOnBeforeSendOfferLetter(HrJobApplication);
        //AttachementFilePaths.Get;
        JobRequisition.Get(HrJobApplication."Requisition No");
        // EmploymentContract.Get(JobRequisition."Contract Type");
        // if EmploymentContract."Contract Type" in [EmploymentContract."Contract Type"::"Long Term"] then begin
        //FileName := PortalReports.IanCreatePathWithVariable(AttachementFilePaths."Appraisal Print Outs") + HrJobApplication."No." + '' + 'OfferLetter' + '.pdf';
        JobApplications.Reset();
            JobApplications.SetRange("No.", HrJobApplication."No.");
            if JobApplications.FindFirst() then begin
                Clear(OfferLetter);
                OfferLetter.SetTableView(JobApplications);
                //OfferLetter.SaveAsPdf(FileName);
            end;
            Recepients.Add(HrJobApplication."E-Mail");
            Subject := 'OFFER LETTER';
            Body := 'Dear ' + Format(HrJobApplication."First Name" + ' ' + HrJobApplication."Middle Name" + ' ' + HrJobApplication."Last Name") + ' <br>We are delighted to inform you that you have been selected for the position of ' +
                  Format(HrJobApplication."Job Title") + ' that you were interviewed on.<br>The letter of offer will follow shortly.' +
                  '<br>Yours faithfully<br>Human Resource';
            Mail.Create(Recepients, Subject, Body, true);
            TempBlob.CreateOutStream(Outs);
            RecRef.Open(Database::"Job Applications");
            fref := RecRef.field(1);
            fref.setrange(HrJobApplication."No.");
            Report.SaveAs(Report::"Offer Letter", '', ReportFormat::Pdf, Outs, RecRef);
            TempBlob.CreateInStream(DocStream);
            Mail.AddAttachment(StrSubstNo('%1 Offer Letter.pdf', HrJobApplication."Job Description"), 'pdf', DocStream);
            Email.Send(Mail);
            RecRef.Close();
        //end;
        // if EmploymentContract."Contract Type" in [EmploymentContract."Contract Type"::"Short Term"] then begin
        //     //FileName := PortalReports.IanCreatePathWithVariable(AttachementFilePaths."Appraisal Print Outs") + HrJobApplication."No." + '' + 'OfferLetter' + '.pdf';
        //     Clear(OfferLetterShortTerm);
        //     OfferLetterShortTerm.SetTableView(HrJobApplication);
        //     //OfferLetterShortTerm.SaveAsPdf(FileName);
        //     Recepients.Add(HrJobApplication."E-Mail");
        //     Subject := 'OFFER LETTER';
        //     Body := 'Dear ' + Format(HrJobApplication."First Name" + ' ' + HrJobApplication."Middle Name" + ' ' + HrJobApplication."Last Name") + ' <br>We are delighted to inform you that you have been selected for the position of ' +
        //           Format(HrJobApplication."Job Title") + ' that you were interviewed on.<br>The letter of offer will follow shortly.' +
        //           '<br>Yours faithfully<br>Human Resource';
        //     Mail.Create(Recepients, Subject, Body, true);
        //     TempBlob.CreateOutStream(Outs);
        //     RecRef.Open(Database::"Job Applications");
        //     fref := RecRef.field(1);
        //     fref.setrange(HrJobApplication."No.");
        //     Report.SaveAs(Report::"Offer Letter- Short Term", '', ReportFormat::Pdf, Outs, RecRef);
        //     TempBlob.CreateInStream(DocStream);
        //     Mail.AddAttachment(StrSubstNo('%1 Offer Letter.pdf', HrJobApplication."Job Description"), 'pdf', DocStream);
        //     Email.Send(Mail);
        //     RecRef.Close();
        // end;
        // //IanSoftFactory.IanSendEmailWithSingleAttachement(Recepients, Subject, Body, 'Offer Letter.pdf', AttachmentType::PDF, Inst);
        IanOnAfterSendOfferLetter(HrJobApplication);
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Job Application Management", 'IanOnAfterSendOfferLetter', '', false, false)]
    local procedure IanChangeStatusOfApplicantToOfferLetter(HrJobApplication: Record "Job Applications")
    begin
        HrJobApplication."Job Application status" := HrJobApplication."Job Application status"::"Offer Letter";
        HrJobApplication.Modify(true);
    end;

    local procedure "*************Automated Checks*************"()
    begin
    end;

    local procedure IanCheckIfJobRequsitionDeadlineIsReached(var JobRequisition: Record "Job Requisition"): Boolean
    begin
        if JobRequisition."End Date" = Today then
            exit(true)
        else
            exit(false);
    end;

    local procedure "****************Send mail notifications********************"()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, codeunit::"Job Application Management", 'IanOnAfterMarkApplicantAsQualified', '', false, false)]
    local procedure IanSendMailNotificationsToSuccessfullApplicant(HrJobApplication: Record "Job Applications")
    var
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAddress: Text;
        Recepients: list of [Text];
        Subject: Text;
        Body: Text;
    begin
        Recepients.add(HrJobApplication."E-Mail");
        Subject := 'Successfull Application';
        Body := 'Dear ' + Format(HrJobApplication."First Name" + ' ' + HrJobApplication."Middle Name" + ' ' + HrJobApplication."Last Name") + ' <br>We acknowledge receipt of your application for the advertised position of' +
              Format(HrJobApplication."Job Title") + ' and thank you for your interest.<br>We are delighted to inform you that your application has been successful.' +
              '<br>You will receive an interview invitation by email in due course.' +
              '<br>Yours faithfully<br>Human Resource';
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepients, Subject, Body);
    end;

    procedure IanSendPoliteRejectionToUnsuccessfulApplicant(HrJobApplication: Record "Job Applications")
    var
        IanSoftFactory: Codeunit IanSoftFactory;
        SenderName: Text;
        SenderAddress: Text;
        Recepients: list of [Text];
        Subject: Text;
        Body: Text;
    begin
        Recepients.Add(HrJobApplication."E-Mail");
        Subject := 'Successfull Application';
        Body := 'Dear ' + Format(HrJobApplication."First Name") + ',' +
              '<br>Thank you for your interest in the ' + Format(HrJobApplication."Job Description") + ' with ' +CompanyName+
              '<br><br>While your skills and background are impressive, we have decided to proceed with other applicants who more closely fit our needs at this time.' +
              '<br><br>We appreciate your time and effort in submitting an application. We encourage you to visit our career portal for additional openings.' +
              '<br><br>Thank you again for your interest in working with '+CompanyName+ ' and we wish you success in your job search and future career.' +
              '<br>Kind regards,' +
                RecruitmentMailFooter();
        IanSoftFactory.IanSendEmailWithoutAttachement(Recepients, Subject, Body);
    end;

    Procedure AcceptOfferLetter(JobApp: Record "Job Applications")
    begin
        JobApp."Accept Offer Letter" := true;
        JobApp.Modify();
    end;

    Procedure GetJobCompetencies(Hrjobs: Record "HR Jobs")
    var
        JobComptencies: Record "Hr Job Competencies";
        HRJobComptencies: Record "Hr Job Competencies";
        EvaluatedGrade: Integer;
        GrantApprovers: Record "Grant Approvers";
        ok: Boolean;
        IsGrade8: Boolean;
        CompetenceCategories: Record "Competence Categories";
    begin
        JobComptencies.Reset();
        JobComptencies.SetRange("Job ID", HRJobs."Job ID");
        if JobComptencies.FindSet() then
            JobComptencies.DeleteAll();

        IsGrade8 := false;
        if Evaluate(EvaluatedGrade, Hrjobs.Grade) then begin
            if EvaluatedGrade >= 8 then
                IsGrade8 := true;
            CompetenceCategories.Reset();
            if IsGrade8 then
                CompetenceCategories.Setfilter("Staff Category",'%1|%2', CompetenceCategories."Staff Category"::Managers,CompetenceCategories."Staff Category"::Both)
            else
                CompetenceCategories.Setfilter("Staff Category",'%1|%2', CompetenceCategories."Staff Category"::Staff,CompetenceCategories."Staff Category"::Both);
            if CompetenceCategories.FindSet() then begin
                repeat
                    HRJobComptencies.init();
                    HRJobComptencies."Job ID" := HRjobs."Job ID";
                    HRJobComptencies."Competence Description" := CompetenceCategories.Category;
                    HRJobComptencies."Line No" := HRJobComptencies.GetLastEntryNo() +1;
                    HRJobComptencies.Insert(true);
                until CompetenceCategories.Next = 0;
            end;
        end;
    end;

    Procedure InitsychometricQuestions(JobApplication: Record "Job Applications")
    var
    RequisitionSychometricQuestions: Record "Req Sychometric Question";
    ApplicationSychometricQuestions: Record "Application Sychometric Quiz";
    ApplicationSychometricQuestionsb: Record "Application Sychometric Quiz";
    begin
        ApplicationSychometricQuestionsb.Reset();
        ApplicationSychometricQuestionsb.SetRange("Job Application No.", JobApplication."No.");
        if ApplicationSychometricQuestionsb.FindSet() then
            ApplicationSychometricQuestionsb.DeleteAll;
        RequisitionSychometricQuestions.Reset();
        RequisitionSychometricQuestions.SetRange("Requisition No.", JobApplication."Requisition No");
        if RequisitionSychometricQuestions.FindSet() then begin
            repeat
                ApplicationSychometricQuestions.Init();
                ApplicationSychometricQuestions."Job Application No." := JobApplication."No.";
                ApplicationSychometricQuestions."Question" := RequisitionSychometricQuestions.Question;
                ApplicationSychometricQuestions."Answer" := '';
                //ApplicationSychometricQuestions."Line No" := ApplicationSychometricQuestions.GetLastEntryNo() +1;
                ApplicationSychometricQuestions.Insert(true);
            until RequisitionSychometricQuestions.Next = 0;
        end;
    end;

    procedure CompanyName():Text
    var
        Company: Record "Company Information";
        begin
            Company.Get;
            exit(Company.Name);
        end;

        Procedure ValidateApplicantID(ApplicantProfile: Record "Job Applicant Profiles")
        var
        ApplicantProfileB: Record "Job Applicant Profiles";
        begin
            ApplicantProfileB.Reset();
            ApplicantProfileB.SetRange("National ID", ApplicantProfile."National ID");
            ApplicantProfileB.SetFilter("No.",'<>%1', ApplicantProfile."No.");
            if ApplicantProfileB.FindFirst() then
                Error('Applicant with ID [%1] already exists', ApplicantProfile."National ID");
        end;

    procedure ValidateApplicantEmailAddress(ApplicantProfile: Record "Job Applicant Profiles")
    var
        ApplicantProfileB: Record "Job Applicant Profiles";
    begin
        ApplicantProfileB.Reset();
        ApplicantProfileB.SetRange("E-Mail", ApplicantProfile."E-Mail");
        ApplicantProfileB.SetFilter("No.",'<>%1', ApplicantProfile."No.");
        if ApplicantProfileB.FindFirst() then
            Error('Applicant with email [%1] already exists', ApplicantProfile."E-Mail");
    end;

    procedure CreateJobApplication(ProfileNo: Code[20]; RequisitionNo: Code[20])ApplicationNo: Code[20];
    var
    JobApplication: Record "Job Applications";
        JobApplicantProfile: Record "Job Applicant Profiles";
    begin
        JobApplicantProfile.Reset();
        JobApplicantProfile.SetRange("No.", ProfileNo);
        if JobApplicantProfile.FindFirst() then begin
            JobApplicantProfile.TestField("National ID");
            JobApplicantProfile.TestField("E-Mail");
        end;
        JobApplication.Init();
        JobApplication."Profile No" := ProfileNo;
        JobApplication."Requisition No" := RequisitionNo;
       
        JobApplication."Job Application status" := JobApplication."Job Application status"::Application;
        JobApplication."Application Date" := Today;
        JobApplication.Insert(true);
        ApplicationNo := JobApplication."No.";
        CopyProfileToJobApplication(JobApplication);
        InitsychometricQuestions(JobApplication);
        ValidateApplicationNo(JobApplication);
    end;

    procedure SubmitJobApplication(ApplicationNo: Code[20]):Boolean
    var
        JobApplication: Record "Job Applications";
        begin
        JobApplication.Reset();
        JobApplication.SetRange("No.", ApplicationNo);
        if JobApplication.FindFirst() then begin
            JobApplication."Job Application status" := JobApplication."Job Application status"::Submited;
            JobApplication.Modify(true);
            AcknowledgeJobApplication(ApplicationNo);
            exit(true);
        end else
        exit(false);
            Error('Job Application with No. %1 does not exist', ApplicationNo);
        end;

    procedure ValidateApplicationNo(var JobApplication: Record "Job Applications")
    var
        JobApplicationB: Record "Job Applications";
    begin
        JobApplicationB.Reset();
        JobApplicationB.SetRange("Requisition No", JobApplication."Requisition No");
        JobApplicationB.SetRange("National ID", JobApplication."National ID");
        JobApplicationB.SetFilter("No.",'<>%1', JobApplication."No.");
        if JobApplicationB.FindFirst() then
            Error('You have already applied for the job %1, %2 ',JobApplication."Job Applying For", JobApplication."Reference No");
    end;

    procedure CopyProfileToJobApplication(var JobApplication: Record "Job Applications")
    var
        ApplicationNo: Code[20];
        ProfileNo: Code[20];
        JobApplicantProfile: Record "Job Applicant Profiles";
    begin
        ApplicationNo := JobApplication."No.";
         ProfileNo := JobApplication."Profile No";
        JobApplicantProfile.Reset();
        JobApplicantProfile.SetRange("No.", JobApplication."Profile No");
        if JobApplicantProfile.FindFirst() then begin
            JobApplication."First Name" := JobApplicantProfile."First Name";
            JobApplication."Middle Name" := JobApplicantProfile."Middle Name";
            JobApplication."Last Name" := JobApplicantProfile."Last Name";
            JobApplication."National ID" := JobApplicantProfile."National ID";
            JobApplication."E-Mail" := JobApplicantProfile."E-Mail";
            JobApplication.Initials:= JobApplicantProfile.Initials;
            JobApplication."E-Mail" := JobApplicantProfile."E-Mail";
            JobApplication."Phone No." := JobApplicantProfile."Phone No.";
            JobApplication."Birth Date" := JobApplicantProfile."Birth Date";
            JobApplication.Gender := JobApplicantProfile.Gender;
            JobApplication."Marital Status" := JobApplicantProfile."Marital Status";
            JobApplication.Address := JobApplicantProfile.Address;
            JobApplication."Address 2" := JobApplicantProfile."Address 2";
            JobApplication."City" := JobApplicantProfile.City;
            JobApplication."Post Code" := JobApplicantProfile."Post Code";
            JobApplication."Country/Region Code" := JobApplicantProfile."Country/Region Code";
            JobApplication."Alt. Address Code" := JobApplicantProfile."Alt. Address Code";
            JobApplication."Alt. Address Start Date" := JobApplicantProfile."Alt. Address Start Date";
            JobApplication."Alt. Address End Date" := JobApplicantProfile."Alt. Address End Date";
            JobApplication.County := JobApplicantProfile.County;
            JobApplication."Sub County" := JobApplicantProfile."Sub County";
            JobApplication.Disabled := JobApplicantProfile.Disabled;
            JobApplication."Describe Disability" := JobApplicantProfile."Describe Disability";
            JobApplication."SHIF Number" := JobApplicantProfile."SHIF Number";
            JobApplication."NSSF Number" := JobApplicantProfile."NSSF Number";
            JobApplication."KRA Number" := JobApplicantProfile."KRA Number";
            JobApplication."Applicant Type" := JobApplicantProfile."Applicant Type";
            JobApplication.Modify();
        end;
       
        CopyApplicantRefereesToJobApplication(ApplicationNo, ProfileNo);
        CopyApplicantQualificationsToJobApplication(ApplicationNo, ProfileNo);
        CopyApplicantExperienceToJobApplication(ApplicationNo, ProfileNo);
        CopyApplicantMembershipToJobApplication(ApplicationNo, ProfileNo);
        CopyApplicantProfQualificationToJobApplication(ApplicationNo, ProfileNo);


    end;

    local Procedure CopyApplicantProfQualificationToJobApplication(ApplicationNo: Code[20]; ProfileNo: Code[20])
    var
        JobApplicantProfQualification: Record "Applicant Prof Qualification";
        JobApplicationProfQualification: Record "Job App Prof Qualification";
        JobApplicationProfQualificationb: Record "Job App Prof Qualification";
    begin
        JobApplicationProfQualificationb.Reset();
        JobApplicationProfQualificationb.SetRange("Job Application No", ApplicationNo);
        if JobApplicationProfQualificationb.FindSet() then
            JobApplicationProfQualificationb.DeleteAll;
        JobApplicantProfQualification.Reset();
        JobApplicantProfQualification.SetRange("Job Applicant No", ProfileNo);
        if JobApplicantProfQualification.FindSet() then begin
            repeat
                JobApplicationProfQualification.Init();
                JobApplicationProfQualification."Job Application No" := ApplicationNo;
                JobApplicationProfQualification."Job Applicant No" := JobApplicantProfQualification."Job Applicant No";
                JobApplicationProfQualification."Line No." := JobApplicantProfQualification."Line No.";
                JobApplicationProfQualification.Qualification := JobApplicantProfQualification.Qualification;
                JobApplicationProfQualification."Professional Examiner" := JobApplicantProfQualification."Professional Examiner";
                JobApplicationProfQualification."From Date" := JobApplicantProfQualification."From Date";
                JobApplicationProfQualification."To Date" := JobApplicantProfQualification."To Date";
                JobApplicationProfQualification."Date Attained" := JobApplicantProfQualification."Date Attained";
                JobApplicationProfQualification."Level Achieved" := JobApplicantProfQualification."Level Achieved";
                JobApplicationProfQualification."Attachment path" := JobApplicantProfQualification."Attachment path";
                JobApplicationProfQualification.Attached := JobApplicantProfQualification.Attached;
                JobApplicationProfQualification.Specialization := JobApplicantProfQualification.Specialization;
                JobApplicationProfQualification.Insert(true);
            until JobApplicantProfQualification.Next = 0;
        end;
    end;

    local Procedure CopyApplicantMembershipToJobApplication(ApplicationNo: Code[20]; ProfileNo: Code[20])
    var
        JobApplicantMembership: Record "Applicant Membership";
        JobApplicationMembership: Record "Job Applicant Membership";
        JobApplicationMembershipb: Record "Job Applicant Membership";
    begin
        JobApplicationMembershipb.Reset();
        JobApplicationMembershipb.SetRange("Application No.", ApplicationNo);
        if JobApplicationMembershipb.FindSet() then
            JobApplicationMembershipb.DeleteAll;
        JobApplicantMembership.Reset();
        JobApplicantMembership.SetRange("Applicant No.", ProfileNo);
        if JobApplicantMembership.FindSet() then begin
            repeat
                JobApplicationMembership.Init();
                JobApplicationMembership."Application No." := ApplicationNo;
                JobApplicationMembership."Applicant No." := JobApplicantMembership."Applicant No.";
                JobApplicationMembership."Line No." := JobApplicantMembership."Line No.";
                JobApplicationMembership."Membership Body" := JobApplicantMembership."Membership Body";
                JobApplicationMembership."Membership No" := JobApplicantMembership."Membership No";
                JobApplicationMembership."Membership Category" := JobApplicantMembership."Membership Category";
                JobApplicationMembership."Renewal Frequency" := JobApplicantMembership."Renewal Frequency";
                JobApplicationMembership."Renewal Cost" := JobApplicantMembership."Renewal Cost";
                JobApplicationMembership."Document Link" := JobApplicantMembership."Document Link";
                JobApplicationMembership.Insert(true);
            until JobApplicantMembership.Next = 0;
        end;
    end;

    local Procedure CopyApplicantExperienceToJobApplication(ApplicationNo: Code[20]; ProfileNo: Code[20])
    var
        JobApplicantExperience: Record "Applicant Work Experience";
        JobApplicationExperience: Record "Job Applicant Work Experience";
        JobApplicationExperienceb: Record "Job Applicant Work Experience";
    begin
        JobApplicationExperienceb.Reset();
        JobApplicationExperienceb.SetRange("Job Application No", ApplicationNo);
        if JobApplicationExperienceb.FindSet() then
            JobApplicationExperienceb.DeleteAll;
        JobApplicantExperience.Reset();
        JobApplicantExperience.SetRange("Applicant No", ProfileNo);
        if JobApplicantExperience.FindSet() then begin
            repeat
                JobApplicationExperience.Init();
                JobApplicationExperience."Job Application No" := ApplicationNo;
                JobApplicationExperience."Job Applicant No" := ProfileNo;
                JobApplicationExperience."Line No" := JobApplicantExperience."Line No";
                JobApplicationExperience.Position := JobApplicantExperience.Position;
                JobApplicationExperience."Job Description" := JobApplicantExperience."Job Description";
                JobApplicationExperience.Institution := JobApplicantExperience.Institution;
                JobApplicationExperience.Period := JobApplicantExperience.Period;
                JobApplicationExperience."Job Responsibility" := JobApplicantExperience."Job Responsibility";
                JobApplicationExperience."Start Date" := JobApplicantExperience."Start Date";
                JobApplicationExperience."End Date" := JobApplicantExperience."End Date";
                JobApplicationExperience."Currently Working Here" := JobApplicantExperience."Currently Working Here";
                JobApplicationExperience."Allowed To Contact Employer" := JobApplicantExperience."Allowed To Contact Employer";
                JobApplicationExperience.Sector := JobApplicantExperience.Sector;
                JobApplicationExperience.Insert(true);
            until JobApplicantExperience.Next = 0;
        end;
    end;

    local procedure CopyApplicantQualificationsToJobApplication(ApplicationNo: Code[20]; ProfileNo: Code[20])
    var
        JobApplicantQualifications: Record "Job Applicant Qualification";
        JobApplicationQualifications: Record "Job Application Qualification";
        JobApplicationQualificationsb: Record "Job Application Qualification";
    begin
        JobApplicationQualificationsb.Reset();
        JobApplicationQualificationsb.SetRange("Job Application No", ApplicationNo);
        if JobApplicationQualificationsb.FindSet() then
            JobApplicationQualificationsb.DeleteAll;
        JobApplicantQualifications.Reset();
        JobApplicantQualifications.SetRange("Job Applicant No", ProfileNo);
        if JobApplicantQualifications.FindSet() then begin
            repeat
                JobApplicationQualifications.Init();
                JobApplicationQualifications."Job Application No" := ApplicationNo;
                JobApplicationQualifications."Job Applicant No" := JobApplicantQualifications."Job Applicant No";
                JobApplicationQualifications."Line No." := JobApplicantQualifications."Line No.";
                JobApplicationQualifications.Level := JobApplicantQualifications.Level;
                JobApplicationQualifications."From Date" := JobApplicantQualifications."From Date";
                JobApplicationQualifications."To Date" := JobApplicantQualifications."To Date";
                JobApplicationQualifications.Type := JobApplicantQualifications.Type;
                JobApplicationQualifications.Description := JobApplicantQualifications.Description;
                JobApplicationQualifications.Institution := JobApplicantQualifications.Institution;
                JobApplicationQualifications.Cost := JobApplicantQualifications.Cost;
                JobApplicationQualifications."Course Grade" := JobApplicantQualifications."Course Grade";
                JobApplicationQualifications."Attachment path" := JobApplicantQualifications."Attachment path";
                JobApplicationQualifications.Nature := JobApplicantQualifications.Nature;
                JobApplicationQualifications."Expiration Date" := JobApplicantQualifications."Expiration Date";
                JobApplicationQualifications."Job Applicant No" := JobApplicantQualifications."Job Applicant No";
                JobApplicationQualifications."Academic Qualification" := JobApplicantQualifications."Academic Qualification";
                JobApplicationQualifications."Professional Examiner" := JobApplicantQualifications."Professional Examiner";
                JobApplicationQualifications.Sector := JobApplicantQualifications.Sector;
                JobApplicationQualifications.Attainment := JobApplicantQualifications.Attainment;
                JobApplicationQualifications.Specialization := JobApplicantQualifications.Specialization;
                JobApplicationQualifications.Ongoing := JobApplicantQualifications.Ongoing;
                JobApplicationQualifications."Certificate No." := JobApplicantQualifications."Certificate No.";
                JobApplicationQualifications.Insert(true);
            until JobApplicantQualifications.Next = 0;
        end;
    end;

    local Procedure CopyApplicantRefereesToJobApplication(ApplicationNo: Code[20]; ProfileNo: Code[20])
    var
        JobApplicantReferees: Record "Job Applicant Referees";
        JobApplicationReferees: Record "Job Application Referees";
        JobApplicationRefereesb: Record "Job Application Referees";
    begin
        JobApplicationRefereesb.Reset();
        JobApplicationRefereesb.SetRange("Application No", ApplicationNo);
        if JobApplicationRefereesb.FindSet() then
            JobApplicationRefereesb.DeleteAll;
        JobApplicantReferees.Reset();
        JobApplicantReferees.SetRange("Job Applicant No", ProfileNo);
        if JobApplicantReferees.FindSet() then begin
            repeat
                JobApplicationReferees.Init();
                JobApplicationReferees."Application No" := ApplicationNo;
                JobApplicationReferees."First Name" := JobApplicantReferees."First Name";
                JobApplicationReferees."Middle Name" := JobApplicantReferees."Middle Name";
                JobApplicationReferees."Last Name" := JobApplicantReferees."Last Name";
                JobApplicationReferees.Instituition := JobApplicantReferees.Instituition;
                JobApplicationReferees.Position := JobApplicantReferees.Position;
                JobApplicationReferees.Email := JobApplicantReferees.Email;
                JobApplicationReferees."Phone No." := JobApplicantReferees."Phone No.";
                JobApplicationReferees."Job Applicant No" := JobApplicantReferees."Job Applicant No";
                JobApplicationReferees."Line No" := JobApplicantReferees."Line No";
                JobApplicationReferees.Insert(true);
            until JobApplicantReferees.Next = 0;
        end;
    end;

    Procedure RecruitmentMailFooter(): Text
    var
        CompanyInfo: Record "Company Information";
        footer: Text;
    begin
        footer := '';
        footer := '<br>Kind Regards,<br>';
        if CompanyInfo.Get() then begin
            footer += CompanyInfo.Name + '<br>';
            footer += 'Recruitment.' + '<br>';
            if CompanyInfo.Address <> '' then
                footer += CompanyInfo.Address + '<br>';
            if CompanyInfo."Address 2" <> '' then
                footer += CompanyInfo."Address 2" + '<br>';
            if CompanyInfo.City <> '' then
                footer += CompanyInfo.City + '<br>';
            if CompanyInfo."Telephone No." <> '' then
                footer += 'Tel: ' + CompanyInfo."Telephone No." + '<br>';
            if (CompanyInfo."Phone No." <> '') and (CompanyInfo."Phone No. 2" <> '') then
                footer += 'Mobile: ' + CompanyInfo."Phone No." + ' ; ' + CompanyInfo."Phone No. 2" + '<br>';
            if (CompanyInfo."Phone No." <> '') and (CompanyInfo."Phone No. 2" = '') then
                footer += 'Mobile: ' + CompanyInfo."Phone No." + '<br>';
            if CompanyInfo."E-Mail" <> '' then
                footer += 'Email: ' + CompanyInfo."E-Mail" + '<br>';
        end;

        exit(footer);
    end;

    procedure CopyJobDetailsToRequisition(ReqNo: Code[20]; JobID: Code[50])
    var
    begin
        CopyJobRequirementsToRequisition(ReqNo, JobID);
        CopyJobResponsibilityToRequisition(ReqNo, JobID);
    end;

    local procedure CopyJobResponsibilityToRequisition(ReqNo: Code[20]; JobID: Code[50])
    var
        HRJobResponsibility: Record "HR Job Responsibility";
        JobRespSpecifications: Record "Job Resp. Specifications";
        RequisitionResponsibility: Record "Job Requisition Responsibility";
        RequisitionReqSpecifications: Record "Requisition Resp Specification";
    begin
        RequisitionResponsibility.Reset();
        RequisitionResponsibility.SetRange("Requisition No", ReqNo);
        RequisitionResponsibility.SetRange("Job ID", JobID);
        if RequisitionResponsibility.FindSet() then
            RequisitionResponsibility.DeleteAll;
        RequisitionReqSpecifications.Reset();
        RequisitionReqSpecifications.SetRange("Requisition No", ReqNo);
        RequisitionReqSpecifications.SetRange("Job ID", JobID);
        if RequisitionReqSpecifications.FindSet() then
            RequisitionReqSpecifications.DeleteAll;

        HRJobResponsibility.Reset();
        HRJobResponsibility.SetRange("Job ID", JobID);
        if HRJobResponsibility.FindSet() then begin
            repeat
                RequisitionResponsibility.Init();
                RequisitionResponsibility."Requisition No" := ReqNo;
                RequisitionResponsibility."Job ID" := JobID;
                RequisitionResponsibility."Responsibility Description" := HRJobResponsibility."Responsibility Description";
                RequisitionResponsibility."Line No" := HRJobResponsibility."Line No";
                RequisitionResponsibility.Insert(true);
            until HRJobResponsibility.Next = 0;
        end;

        JobRespSpecifications.Reset();
        JobRespSpecifications.SetRange("Job Id", JobID);
        if JobRespSpecifications.FindSet() then begin
            repeat
                RequisitionReqSpecifications.Init();
                RequisitionReqSpecifications."Requisition No" := ReqNo;
                RequisitionReqSpecifications."Job Id" := JobID;
                RequisitionReqSpecifications."Responsibility Line No" := JobRespSpecifications."Responsibility Line No";
                RequisitionReqSpecifications.Specification := JobRespSpecifications.Specification;
                RequisitionReqSpecifications."Line No." := JobRespSpecifications."Line No.";

                RequisitionReqSpecifications.Insert(true);
            until JobRespSpecifications.Next = 0;
        end;
    end;

    local procedure CopyJobRequirementsToRequisition(ReqNo: Code[20]; JobID: Code[50])
    var
        HRJobRequirements: Record "HR Job Requirements";
        JobReqSpecifications: Record "Job Req. Specifications";
        RequisitionJobRequirements: Record "Requisition Job Requirements";
        RequisitionReqSpecifications: Record "Requisition Req Specification";
    begin
        RequisitionJobRequirements.Reset();
        RequisitionJobRequirements.SetRange("Requisition No.", ReqNo);
        RequisitionJobRequirements.SetRange("Job ID", JobID);
        if RequisitionJobRequirements.FindSet() then
            RequisitionJobRequirements.DeleteAll;
        RequisitionReqSpecifications.Reset();
        RequisitionReqSpecifications.SetRange("Requisition No.", ReqNo);
        RequisitionReqSpecifications.SetRange("Job ID", JobID);
        if RequisitionReqSpecifications.FindSet() then
            RequisitionReqSpecifications.DeleteAll;

        HRJobRequirements.Reset();
        HRJobRequirements.SetRange("Job ID", JobID);
        if HRJobRequirements.FindSet() then begin
            repeat
                RequisitionJobRequirements.Init();
                RequisitionJobRequirements."Requisition No." := ReqNo;
                RequisitionJobRequirements."Job ID" := JobID;
                RequisitionJobRequirements.Requirement := HRJobRequirements.Requirement;
                RequisitionJobRequirements."Requirement Description" := HRJobRequirements."Requirement Description";
                RequisitionJobRequirements.Insert(true);
            until HRJobRequirements.Next = 0;
        end;

        JobReqSpecifications.Reset();
        JobReqSpecifications.SetRange("Job Id", JobID);
        if JobReqSpecifications.FindSet() then begin
            repeat
                RequisitionReqSpecifications.Init();
                RequisitionReqSpecifications."Requisition No." := ReqNo;
                RequisitionReqSpecifications."Job Id" := JobID;
                RequisitionReqSpecifications."Requirement Line No" := JobReqSpecifications."Requirement Line No";
                RequisitionReqSpecifications."Requirement Specifiaction" := JobReqSpecifications."Requirement Specifiaction";
                RequisitionReqSpecifications.Score := JobReqSpecifications.Score;
                RequisitionReqSpecifications.Priority := JobReqSpecifications.Priority;
                RequisitionReqSpecifications.Mandatory := JobReqSpecifications.Mandatory;
                RequisitionReqSpecifications.Nature := JobReqSpecifications.Nature;
                RequisitionReqSpecifications."Level/Examiner" := JobReqSpecifications."Level/Examiner";
                RequisitionReqSpecifications."Education Level" := JobReqSpecifications."Education Level";
                RequisitionReqSpecifications."Level/Examiner Description" := JobReqSpecifications."Level/Examiner Description";
                RequisitionReqSpecifications."Qualification Sector" := JobReqSpecifications."Qualification Sector";
                RequisitionReqSpecifications.Insert(true);
            until JobReqSpecifications.Next = 0;
        end;
    end;

    procedure GetGradeAllowances(Grade: Code[10]; EmpPostingGroup: Code[20]) TotalAllowance: Decimal
    var
        IncomeDeductionConfiguration: Record "Income/Deduction Configuration";
        SalaryScalePointers: Record "Salary Scale Pointers";
        Allowance: Decimal;
    begin
        Allowance := 0;
        TotalAllowance := 0;
        SalaryScalePointers.Reset();
        SalaryScalePointers.SetCurrentKey("Basic Pay");
        SalaryScalePointers.SetRange(Scale, Grade);
        SalaryScalePointers.SetRange("Employee Posting group", EmpPostingGroup);
        if SalaryScalePointers.FindFirst() then begin
            Allowance := SalaryScalePointers."Basic Pay";
        end;
        IncomeDeductionConfiguration.Reset();
        IncomeDeductionConfiguration.SetCurrentKey(Amount);
        IncomeDeductionConfiguration.SetRange(Scale, Grade);
        IncomeDeductionConfiguration.SetFilter(Step, '');
        IncomeDeductionConfiguration.SetRange(Type, IncomeDeductionConfiguration.Type::Income);
        IncomeDeductionConfiguration.SetRange("Employee Posting group", EmpPostingGroup);
        if IncomeDeductionConfiguration.FindSet() then begin
            repeat
                Allowance += IncomeDeductionConfiguration.Amount;
            until IncomeDeductionConfiguration.Next() = 0;
        end;
        IncomeDeductionConfiguration.Reset();
        IncomeDeductionConfiguration.SetCurrentKey(Amount);
        IncomeDeductionConfiguration.SetRange(Scale, Grade);
        IncomeDeductionConfiguration.SetFilter(Step, '<>%1', '');
        IncomeDeductionConfiguration.SetRange(Type, IncomeDeductionConfiguration.Type::Income);
        IncomeDeductionConfiguration.SetRange("Employee Posting group", EmpPostingGroup);
        if IncomeDeductionConfiguration.FindSet() then begin
            repeat
                Allowance += IncomeDeductionConfiguration.Amount;
            until IncomeDeductionConfiguration.Next() = 0;
        end;
        TotalAllowance := Allowance;
        exit(TotalAllowance);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Custom Documents", IanOnAfterReleaseJobRequsition, '', false, false)]
    local procedure IanOnAfterReleaseJobRequsition(var JobRequisition: Record "Job Requisition")
    var
        RecruitmentPlan: Record "Recruitment Plan";
        Factory: Codeunit IanSoftFactory;
    begin
        if JobRequisition."Budget Code" = '' then begin
            JobRequisition."Budget Code" := Factory.GetBudgetCode(Today);
            JobRequisition.Modify();
        end;
            
        RecruitmentPlan.Reset();
        RecruitmentPlan.SetRange("Budget Code", JobRequisition."Budget Code");
        if not RecruitmentPlan.FindFirst() then begin
            RecruitmentPlan.Init();
            RecruitmentPlan."Budget Code" := JobRequisition."Budget Code";
            RecruitmentPlan.Description := JobRequisition."Budget Code" + ' Recruitment Plan';
            RecruitmentPlan.Insert(true);
        end;
    end;

    Procedure GetStaffShortlistingCommittee(EmpNo: Code[20])Res: Text
    var
        ShortlistingCommittee: Record "Shortlisting Committee";
        ShortlistingCommitteeMembers: Record "Shortlisting Members";
        JObj: JsonObject;
        JArray: JsonArray;
        JToken: JsonToken;
    begin
        Clear(JObj);
        Clear(JArray);
        Clear(Res);
        ShortlistingCommitteeMembers.Reset();
        ShortlistingCommitteeMembers.SetRange("Commitee No", EmpNo);
        if ShortlistingCommitteeMembers.FindSet() then begin
            repeat
              Clear(JObj);
                JObj.Add('Committee No', ShortlistingCommitteeMembers."ShortList No");
                JObj.Add('Member No', ShortlistingCommitteeMembers."Commitee No");
                JObj.Add('Member Name', ShortlistingCommitteeMembers."Employee Name");
                JObj.Add('Member Role',format(ShortlistingCommitteeMembers.Role));
                JArray.Add(JObj);
            until ShortlistingCommitteeMembers.Next() = 0;
            JArray.WriteTo(Res);
        end
        else begin
            Clear(JObj);
            JObj.Add('Success', 'Officer does not belong to any shortlisting committee');
            JArray.Add(JObj);
            JArray.WriteTo(Res);
        end;
        exit(Res);
    end;

    Procedure CreateEmpJobApplication(EmpNo: Code[20]; RequisitionNo: Code[20]) ApplicationNo: Code[20]
    var
        Emp: Record Employee;
        JobApplication: Record "Job Applications";
        Genjnlline: Record "Gen. Journal Line";
    begin
        Emp.Get(EmpNo);
        JobApplication.Init();
        JobApplication."Profile No" := Emp."No.";
        JobApplication.Validate("Requisition No", RequisitionNo);
        JobApplication."Job Application status" := JobApplication."Job Application status"::Application;
        JobApplication."Application Date" := Today;
        JobApplication."National ID" := Emp."National ID";
        JobApplication."E-Mail" := Emp."E-Mail";
        JobApplication."Phone No." := Emp."Phone No.";
        JobApplication."First Name" := Emp."First Name";
        JobApplication."Middle Name" := Emp."Middle Name";
        JobApplication."Last Name" := Emp."Last Name";
        JobApplication."Birth Date" := Emp."Birth Date";
        JobApplication.Gender := Emp.Gender.AsInteger();
        JobApplication."Marital Status" := Emp."Marital Status";
        JobApplication.Address := Emp.Address;
        JobApplication."Address 2" := Emp."Address 2";
        JobApplication."City" := Emp.City;
        JobApplication."Post Code" := Emp."Post Code";
        JobApplication."Country/Region Code" := Emp."Country/Region Code";
        JobApplication.Title := Emp.Title;
        JobApplication."National ID" := Emp."National ID";
        JobApplication."Alt. Address Code" := Emp."Alt. Address Code";
        JobApplication."Alt. Address Start Date" := Emp."Alt. Address Start Date";
        JobApplication."Alt. Address End Date" := Emp."Alt. Address End Date";
        JobApplication.County := Emp.County;
        JobApplication."Sub County" := Emp."Sub-County";
        JobApplication."National ID" := Emp."National ID";
        JobApplication."SHIF Number" := Emp."SHIF Number";
        JobApplication."NSSF Number" := Emp."NSSF Number";
        JobApplication."KRA Number" := Emp."KRA Number";
        JobApplication."Applicant Type" := JobApplication."Applicant Type"::Internal;
        JobApplication."Job Application status" := JobApplication."Job Application status"::Application;
        JobApplication.Disabled := Emp.Disabled;
        JobApplication."Describe Disability" := Emp."Describe Disability";
        JobApplication.Insert(true);
        ValidateApplicationNo(JobApplication);
        ApplicationNo := JobApplication."No.";
        CopyEmployeeQualificationsToJobApplication(ApplicationNo, EmpNo);
        CopyEmployeeExperienceToJobApplication(ApplicationNo, EmpNo);
        CopyEmpCertificates(ApplicationNo, EmpNo);
        CopyEmployeeRefereesToJobApplication(ApplicationNo, EmpNo);
        CopyEmpMembershipBodies(ApplicationNo, EmpNo);
        InitsychometricQuestions(JobApplication);
        Commit;
    end;

    local Procedure CopyEmployeeQualificationsToJobApplication(ApplicationNo: Code[20]; EmpNo: Code[20])
    var
        JobApplicationQualifications: Record "Job Application Qualification";
        JobApplicationQualificationsb: Record "Job Application Qualification";
        EmployeeQualification: Record "Employee Qualification";
        EmployeeQualificationb: Record "Employee Qualification";
    begin
        JobApplicationQualificationsb.Reset();
        JobApplicationQualificationsb.SetRange("Job Application No", ApplicationNo);
        if JobApplicationQualificationsb.FindSet() then
            JobApplicationQualificationsb.DeleteAll;
        EmployeeQualificationb.Reset();
        EmployeeQualificationb.SetRange("Employee No.", EmpNo);
        if EmployeeQualificationb.FindSet() then begin
            repeat
                JobApplicationQualifications.Init();
                JobApplicationQualifications."Job Application No" := ApplicationNo;
                JobApplicationQualifications."Job Applicant No" := EmployeeQualificationb."Employee No.";
                JobApplicationQualifications."Line No." := EmployeeQualificationb."Line No.";
                JobApplicationQualifications.Level := EmployeeQualificationb.Level;
                JobApplicationQualifications."From Date" := EmployeeQualificationb."From Date";
                JobApplicationQualifications."To Date" := EmployeeQualificationb."To Date";
                JobApplicationQualifications.Type := EmployeeQualificationb.Type;
                JobApplicationQualifications.Description := EmployeeQualificationb.Description;
                JobApplicationQualifications.Institution := EmployeeQualificationb."Institution/Company";
                JobApplicationQualifications.Cost := EmployeeQualificationb.Cost;
                JobApplicationQualifications."Course Grade" := EmployeeQualificationb."Course Grade";
                JobApplicationQualifications."Attachment path" := EmployeeQualificationb."Attachment path";
                JobApplicationQualifications.Nature := EmployeeQualificationb.Nature;
                JobApplicationQualifications."Expiration Date" := EmployeeQualificationb."Expiration Date";
                JobApplicationQualifications."Job Applicant No" := EmployeeQualificationb."Employee No.";
                JobApplicationQualifications."Academic Qualification" := EmployeeQualificationb."Academic Qualification";
                JobApplicationQualifications."Professional Examiner" := EmployeeQualificationb."Professional Examiner";
                JobApplicationQualifications.Sector := EmployeeQualificationb.Sector;
                JobApplicationQualifications.Attainment := EmployeeQualificationb.Attainment;
                JobApplicationQualifications.Specialization := EmployeeQualificationb.Specialization;
                JobApplicationQualifications.Ongoing := EmployeeQualificationb.Ongoing;
                JobApplicationQualifications."Certificate No." := EmployeeQualificationb."Certificate No.";
                JobApplicationQualifications.Insert(true);
            until EmployeeQualificationb.Next = 0;
        end;
    end;

    local Procedure CopyEmployeeRefereesToJobApplication(ApplicationNo: Code[20]; EmpNo: Code[20])
    var
        JobApplicationReferees: Record "Job Application Referees";
        JobApplicationRefereesb: Record "Job Application Referees";
        EmployeeReferees: Record "Employee Referees";
        EmployeeRefereesb: Record "Employee Referees";
    begin
        JobApplicationRefereesb.Reset();
        JobApplicationRefereesb.SetRange("Application No", ApplicationNo);
        if JobApplicationRefereesb.FindSet() then
            JobApplicationRefereesb.DeleteAll;
        EmployeeRefereesb.Reset();
        EmployeeRefereesb.SetRange("Employee No", EmpNo);
        if EmployeeRefereesb.FindSet() then begin
            repeat
                JobApplicationReferees.Init();
                JobApplicationReferees."Application No" := ApplicationNo;
                JobApplicationReferees."First Name" := EmployeeRefereesb."First Name";
                JobApplicationReferees."Middle Name" := EmployeeRefereesb."Middle Name";
                JobApplicationReferees."Last Name" := EmployeeRefereesb."Last Name";
                JobApplicationReferees.Instituition := EmployeeRefereesb.Instituition;
                JobApplicationReferees.Position := EmployeeRefereesb.Position;
                JobApplicationReferees.Email := EmployeeRefereesb.Email;
                JobApplicationReferees."Phone No." := EmployeeRefereesb."Phone No.";
                JobApplicationReferees."Job Applicant No" := EmpNo;
                JobApplicationReferees."Line No" := EmployeeRefereesb."Line No";
                JobApplicationReferees.Insert(true);
            until EmployeeRefereesb.Next = 0;
        end;
    end;

    local Procedure CopyEmployeeExperienceToJobApplication(ApplicationNo: Code[20]; EmpNo: Code[20])
    var
        JobApplicationExperience: Record "Job Applicant Work Experience";
        JobApplicationExperienceb: Record "Job Applicant Work Experience";
        EmployeeExperience: Record "Employee Work History";
        EmployeeExperienceb: Record "Employee Work History";
    begin
        JobApplicationExperienceb.Reset();
        JobApplicationExperienceb.SetRange("Job Application No", ApplicationNo);
        if JobApplicationExperienceb.FindSet() then
            JobApplicationExperienceb.DeleteAll;
        EmployeeExperienceb.Reset();
        EmployeeExperienceb.SetRange("Employee No.", EmpNo);
        if EmployeeExperienceb.FindSet() then begin
            repeat
                JobApplicationExperience.Init();
                JobApplicationExperience."Job Application No" := ApplicationNo;
                JobApplicationExperience."Job Applicant No" := EmployeeExperienceb."Employee No.";
                JobApplicationExperience."Line No" := EmployeeExperienceb."Line No.";
                JobApplicationExperience.Position := EmployeeExperienceb."Position Held";
                JobApplicationExperience."Job Description" := EmployeeExperienceb."Job Description";
                JobApplicationExperience.Institution := EmployeeExperienceb."Institution/Company";
                JobApplicationExperience."Job Responsibility" := EmployeeExperienceb."Job Responsibility";
                JobApplicationExperience."Start Date" := EmployeeExperienceb."From Date";
                JobApplicationExperience."End Date" := EmployeeExperienceb."To Date";
                JobApplicationExperience."Currently Working Here" := EmployeeExperienceb."Currently Working Here";
                JobApplicationExperience."Allowed To Contact Employer" := EmployeeExperienceb."Allowed To Contact Employer";
                JobApplicationExperience.Sector := EmployeeExperienceb.Sector;
                JobApplicationExperience.Insert(true);
            until EmployeeExperienceb.Next = 0;
        end;
    end;

    local Procedure CopyEmpCertificates(ApplicationNo: Code[20]; EmpNo: Code[20])
    var
        EmployeeCertificates: Record "Employee Certifications";
        JobApplicationCertificates: Record "Job App Prof Qualification";
        JobApplicationCertificatesb: Record "Job App Prof Qualification";
        begin
        JobApplicationCertificatesb.Reset();
        JobApplicationCertificatesb.SetRange("Job Application No", ApplicationNo);
        if JobApplicationCertificatesb.FindSet() then
            JobApplicationCertificatesb.DeleteAll;
        EmployeeCertificates.Reset();
        EmployeeCertificates.SetRange("Employee No.", EmpNo);
        if EmployeeCertificates.FindSet() then begin
            repeat
                JobApplicationCertificates.Init();
                JobApplicationCertificates."Job Application No" := ApplicationNo;
                JobApplicationCertificates."Job Applicant No" := EmployeeCertificates."Employee No.";
                JobApplicationCertificates."Line No." := EmployeeCertificates."Line No.";
                JobApplicationCertificates.Qualification := EmployeeCertificates.Qualification;
                JobApplicationCertificates."Professional Examiner" := EmployeeCertificates."Professional Examiner";
                JobApplicationCertificates."From Date" := EmployeeCertificates."From Date";
                JobApplicationCertificates."To Date" := EmployeeCertificates."To Date";
                JobApplicationCertificates."Date Attained" := EmployeeCertificates."Date Attained";
                JobApplicationCertificates."Level Achieved" := EmployeeCertificates."Level Achieved";
                JobApplicationCertificates."Attachment path" := EmployeeCertificates."Attachment path";
                JobApplicationCertificates.Attached := EmployeeCertificates.Attached;
                JobApplicationCertificates.Specialization := EmployeeCertificates.Specialization;
                JobApplicationCertificates."Certificate No.":= EmployeeCertificates."Certificate No";
                JobApplicationCertificates.Insert(true);
            until EmployeeCertificates.Next = 0;
        end;
        end;

    local Procedure CopyEmpMembershipBodies(ApplicationNo: Code[20]; EmpNo: Code[20])
    var
    EmployeeProfessionalBodies: Record "Employee Proffesional Bodies";
        JobApplicationMembershipBodies: Record "Job Applicant Membership";
        JobApplicationMembershipBodiesb: Record "Job Applicant Membership";
    begin
        JobApplicationMembershipBodiesb.Reset();
        JobApplicationMembershipBodiesb.SetRange("Application No.", ApplicationNo);
        if JobApplicationMembershipBodiesb.FindSet() then
            JobApplicationMembershipBodiesb.DeleteAll;
        EmployeeProfessionalBodies.Reset();
        EmployeeProfessionalBodies.SetRange("Employee No.", EmpNo);
        if EmployeeProfessionalBodies.FindSet() then begin
            repeat
                JobApplicationMembershipBodies.Init();
                JobApplicationMembershipBodies."Application No." := ApplicationNo;
                JobApplicationMembershipBodies."Applicant No." := EmployeeProfessionalBodies."Employee No.";
                JobApplicationMembershipBodies."Line No." := EmployeeProfessionalBodies."Line No.";
                JobApplicationMembershipBodies."Membership Body" := EmployeeProfessionalBodies."Membership Body";
                JobApplicationMembershipBodies."Membership No" := EmployeeProfessionalBodies."Membership No";
                JobApplicationMembershipBodies."Membership Category" := EmployeeProfessionalBodies."Membership Category";
                JobApplicationMembershipBodies."Renewal Frequency" := EmployeeProfessionalBodies."Renewal Frequency";
                JobApplicationMembershipBodies."Renewal Cost" := EmployeeProfessionalBodies."Renewal Cost";
                JobApplicationMembershipBodies."Document Link" := EmployeeProfessionalBodies."Document Link";
                JobApplicationMembershipBodies.Insert(true);
            until EmployeeProfessionalBodies.Next = 0;
        end;
    end;

    procedure GetParsedData(ProfileNo: Code[20]; JsonData: Text): Text
    var
        ResultObj: JsonObject;
        ResultToken: JsonToken;
        ApplicantProfile: Record "Job Applicant Profiles";
        ApplicantReferee: Record "Job Applicant Referees";
        ApplicantWorkExperience: Record "Applicant Work Experience";
        ApplicantQualification: Record "Job Applicant Qualification";
        ApplicantProfessionalQualification: Record "Applicant Prof Qualification";
        ApplicantMembership: Record "Applicant Membership";
        ApplicantRefereeb: Record "Job Applicant Referees";
        ApplicantWorkExperienceb: Record "Applicant Work Experience";
        ApplicantQualificationb: Record "Job Applicant Qualification";
        ApplicantProfessionalQualificationb: Record "Applicant Prof Qualification";
        ApplicantMembershipb: Record "Applicant Membership";
        jobj: JsonObject;
        PersonalInfoObj: JsonObject;
        RefereeObj: JsonObject;
        WorkExperienceObj: Jsonobject;
        QualificationObj: JsonObject;
        ProfessionalQualificationObj: JsonObject;
        MembershipObj:JsonObject;
        PersonalInfoArr: JsonArray;
        RefereeArr: JsonArray;
        QualificationArr: JsonArray;
        ProfessionalQualificationsArr: JsonArray;
        WorkExperienceArr: JsonArray;
        MembershipsArr: JsonArray;
        PersonalInfoToken: JsonToken;
        RefereeToken: JsonToken;
        WorkExperienceToken: JsonToken;
        QualificationToken: JsonToken;
        ProfessionalQualificationToken: JsonToken;
        membershipToken: JsonToken;
        AppProfile: Record "Job Applicant Profiles";
        varDate:Date;
        ResArr: JsonArray;
        ResObj: JsonObject;
        ResToken: JsonToken;
        ResText: Text;
    begin
        ApplicantProfile.Reset();
        ApplicantProfile.SetRange("No.", ProfileNo);
        if ApplicantProfile.findfirst() then begin
      
        Clear(ResultObj);
       if not ResultObj.ReadFrom(JsonData) then
       exit;
        if ResultObj.get('personal_info', ResultToken) then begin
            PersonalInfoObj := ResultToken.AsObject();
            if PersonalInfoObj.Get('first_name', PersonalInfoToken) then begin
                if not PersonalInfoToken.AsValue().IsNull then
                    ApplicantProfile."First Name" := PersonalInfoToken.AsValue().AsText();
            end;
            if PersonalInfoObj.Get('middle_name', PersonalInfoToken) then begin
                if not PersonalInfoToken.AsValue().IsNull then
                    ApplicantProfile."Middle Name" := PersonalInfoToken.AsValue().AsText();
            end;
            if PersonalInfoObj.Get('last_name', PersonalInfoToken) then begin
                if not PersonalInfoToken.AsValue().IsNull then
                    ApplicantProfile."Last Name" := PersonalInfoToken.AsValue().AsText();
            end; 
            // if PersonalInfoObj.Get('gender',PersonalInfoToken) then begin
            //     ApplicantProfile."Gender" := PersonalInfoToken.AsValue().AsText();
            // end;
            if PersonalInfoObj.Get('birth_date', PersonalInfoToken) then begin
                if not PersonalInfoToken.AsValue().IsNull then
                    ApplicantProfile."Birth Date" := PersonalInfoToken.AsValue().AsDate();
            end;
            if PersonalInfoObj.Get('email', PersonalInfoToken) then begin
                if not PersonalInfoToken.AsValue().IsNull then
                    ApplicantProfile."E-Mail" := PersonalInfoToken.AsValue().AsText();
            end;
            if PersonalInfoObj.Get('address', PersonalInfoToken) then begin
                if not PersonalInfoToken.AsValue().IsNull then
                    ApplicantProfile.Address := PersonalInfoToken.AsValue().AsText();
            end;
            if PersonalInfoObj.Get('address_2', PersonalInfoToken) then begin
                if not PersonalInfoToken.AsValue().IsNull then
                    ApplicantProfile."Address 2" := PersonalInfoToken.AsValue().AsText();
            end;
            if PersonalInfoObj.Get('city', PersonalInfoToken) then begin
                if not PersonalInfoToken.AsValue().IsNull then
                    ApplicantProfile.City := PersonalInfoToken.AsValue().AsText();
            end;
            if PersonalInfoObj.Get('post_code', PersonalInfoToken) then begin
                if not PersonalInfoToken.AsValue().IsNull then
                    ApplicantProfile."Post Code" := PersonalInfoToken.AsValue().AsText();
            end;
            if PersonalInfoObj.Get('country_region_code', PersonalInfoToken) then begin
                if not PersonalInfoToken.AsValue().IsNull then
                    ApplicantProfile."Country/Region Code" := PersonalInfoToken.AsValue().AsText();
            end;
            if PersonalInfoObj.Get('county', PersonalInfoToken) then begin
                if not PersonalInfoToken.AsValue().IsNull then
                    ApplicantProfile.County := PersonalInfoToken.AsValue().AsText();
            end;
            if PersonalInfoObj.Get('sub_county', PersonalInfoToken) then begin
                if not PersonalInfoToken.AsValue().IsNull then
                    ApplicantProfile."Sub County" := PersonalInfoToken.AsValue().AsText();
            end;
            if PersonalInfoObj.Get('national_id', PersonalInfoToken) then begin
                if not PersonalInfoToken.AsValue().IsNull then
                    ApplicantProfile."National ID" := PersonalInfoToken.AsValue().AsText();
            end;
            if PersonalInfoObj.Get('phone_no', PersonalInfoToken) then begin
                if not PersonalInfoToken.AsValue().IsNull then
                    ApplicantProfile."Phone No." := PersonalInfoToken.AsValue().AsText();
            end;
            if PersonalInfoObj.Get('title', PersonalInfoToken) then begin
                if not PersonalInfoToken.AsValue().IsNull then
                    ApplicantProfile.Title := PersonalInfoToken.AsValue().AsText();
            end;
            // if PersonalInfoObj.Get('marital_status',PersonalInfoToken) then begin
            // if not PersonalInfoToken.AsValue().IsNull then
            //     ApplicantProfile."Marital Status" := PersonalInfoToken.AsValue().AsText();
            // end;
            if PersonalInfoObj.Get('disability', PersonalInfoToken) then begin
                if not PersonalInfoToken.AsValue().IsNull then
                    ApplicantProfile.Disabled := PersonalInfoToken.AsValue().AsBoolean();
            end;
          
        end;
        if ResultObj.get('qualifications', ResultToken) then begin
                ApplicantQualificationb.Reset();
                ApplicantQualificationb.SetRange("Job Applicant No", ProfileNo);
                if ApplicantQualificationb.FindSet() then
                    ApplicantQualificationb.DeleteAll;
            QualificationArr := ResultToken.AsArray();
            foreach QualificationToken in QualificationArr do begin
                    ApplicantQualification.init();
                ApplicantQualification."Job Applicant No" := ProfileNo;
                QualificationObj := QualificationToken.AsObject();
                if QualificationObj.Get('institution', QualificationToken) then begin
                    if not QualificationToken.AsValue().IsNull then
                        ApplicantQualification.Validate("Institution", QualificationToken.AsValue().AsText());
                end;
                if QualificationObj.Get('qualification', QualificationToken) then begin
                    if not QualificationToken.AsValue().IsNull then
                        ApplicantQualification.Validate("Academic Qualification", QualificationToken.AsValue().AsText());
                end;
                if QualificationObj.Get('level', QualificationToken) then begin
                    if not QualificationToken.AsValue().IsNull then
                        ApplicantQualification.Level := QualificationToken.AsValue().AsText();
                end;
                if QualificationObj.Get('start_date', QualificationToken) then begin
                    if not QualificationToken.AsValue().IsNull then
                    if evaluate(varDate,QualificationToken.AsValue().AsText()) then
                        ApplicantQualification."From Date" := varDate;
                end;
                if QualificationObj.Get('end_date', QualificationToken) then begin
                    if not QualificationToken.AsValue().IsNull then
                     if evaluate(varDate,QualificationToken.AsValue().AsText()) then
                        ApplicantQualification."To Date" := VarDate;
                end;
                if QualificationObj.Get('grade_score', QualificationToken) then begin
                    if not QualificationToken.AsValue().IsNull then
                    if evaluate(varDate,QualificationToken.AsValue().AsText()) then
                        ApplicantQualification.Attainment := QualificationToken.AsValue().AsText();
                end;
                ApplicantQualification.insert(true);
            end;
        end;
        if ResultObj.get('work_experience', ResultToken) then begin
                ApplicantWorkExperienceb.Reset();
                ApplicantWorkExperienceb.SetRange("Applicant No", ProfileNo);
                if ApplicantWorkExperienceb.FindSet() then
                    ApplicantWorkExperienceb.DeleteAll;
            WorkExperienceArr := ResultToken.AsArray();
            foreach WorkExperienceToken in WorkExperienceArr do begin
                ApplicantWorkExperience.init();
                ApplicantWorkExperience."Applicant No" := ProfileNo;
                WorkExperienceObj := WorkExperienceToken.AsObject();
                if WorkExperienceObj.Get('position', WorkExperienceToken) then begin
                    if not WorkExperienceToken.AsValue().IsNull then
                        ApplicantWorkExperience.Validate(Position, WorkExperienceToken.AsValue().AsText());
                end;
                if WorkExperienceObj.Get('company', WorkExperienceToken) then begin
                    if not WorkExperienceToken.AsValue().IsNull then
                        ApplicantWorkExperience.Validate(Institution, WorkExperienceToken.AsValue().AsText());
                end;
                if WorkExperienceObj.Get('start_date', WorkExperienceToken) then begin
                    if not WorkExperienceToken.AsValue().IsNull then
                    if evaluate(varDate,WorkExperienceToken.AsValue().AsText()) then
                        ApplicantWorkExperience."Start Date" := VarDate;
                end;
                if WorkExperienceObj.Get('end_date', WorkExperienceToken) then begin
                    if not WorkExperienceToken.AsValue().IsNull then
                    if evaluate(varDate, WorkExperienceToken.AsValue().AsText) then
                        ApplicantWorkExperience."End Date" := VarDate;
                end;
                if WorkExperienceObj.Get('responsibilities', WorkExperienceToken) then begin
                    if not WorkExperienceToken.AsValue().IsNull then
                        ApplicantWorkExperience."Job Responsibility" := Copystr(WorkExperienceToken.AsValue().AsText(), 1, 1050);
                end;
                ApplicantWorkExperience.insert(true);
            end;
        end;
        if ResultObj.get('referees', ResultToken) then begin
                ApplicantRefereeb.Reset();
                ApplicantRefereeb.SetRange("Job Applicant No", ProfileNo);
                if ApplicantRefereeb.FindSet() then
                    ApplicantRefereeb.DeleteAll;
            RefereeArr := ResultToken.AsArray();
            foreach RefereeToken in RefereeArr do begin
                ApplicantReferee.init();
                ApplicantReferee."Job Applicant No" := ProfileNo;
                RefereeObj := RefereeToken.AsObject();
                if RefereeObj.Get('name', RefereeToken) then begin
                    if not RefereeToken.AsValue().IsNull then
                        ApplicantReferee.Validate(Name, RefereeToken.AsValue().AsText());
                end;
                if RefereeObj.Get('email', RefereeToken) then begin
                    if not RefereeToken.AsValue().IsNull then
                        ApplicantReferee.Validate("EMail", RefereeToken.AsValue().AsText());
                end;
                if RefereeObj.Get('phone', RefereeToken) then begin
                    if not RefereeToken.AsValue().IsNull then
                        ApplicantReferee.Validate("Phone No.", RefereeToken.AsValue().AsText());
                end;
                ApplicantReferee.insert(true);
            end;
        end;
        if ResultObj.get('professional_qualifications', ResultToken) then begin
                ApplicantProfessionalQualificationb.Reset();
                ApplicantProfessionalQualificationb.SetRange("Job Applicant No", ProfileNo);
                if ApplicantProfessionalQualificationb.FindSet() then
                    ApplicantProfessionalQualificationb.DeleteAll;
            ProfessionalQualificationsArr := ResultToken.AsArray();
            foreach ProfessionalQualificationToken in ProfessionalQualificationsArr do begin
                ApplicantProfessionalQualification.init();
                ApplicantProfessionalQualification."Job Applicant No" := ProfileNo;
                ProfessionalQualificationObj := ProfessionalQualificationToken.AsObject();
                if ProfessionalQualificationObj.Get('qualification', ProfessionalQualificationToken) then begin
                    if not ProfessionalQualificationToken.AsValue().IsNull then
                        ApplicantProfessionalQualification.Validate(Qualification, ProfessionalQualificationToken.AsValue().AsText());
                end;
                if ProfessionalQualificationObj.Get('level', ProfessionalQualificationToken) then begin
                    if not ProfessionalQualificationToken.AsValue().IsNull then
                        ApplicantProfessionalQualification."Level Achieved" := ProfessionalQualificationToken.AsValue().AsText();
                end;
                if ProfessionalQualificationObj.Get('start_date', ProfessionalQualificationToken) then begin
                    if not ProfessionalQualificationToken.AsValue().IsNull then
                    if evaluate(varDate,ProfessionalQualificationToken.AsValue().AsText()) then
                        ApplicantProfessionalQualification."From Date" := VarDate;
                end;
                if ProfessionalQualificationObj.Get('end_date', ProfessionalQualificationToken) then begin
                    if not ProfessionalQualificationToken.AsValue().IsNull then
                    if evaluate(varDate,ProfessionalQualificationToken.AsValue().AsText()) then
                        ApplicantProfessionalQualification."To Date" := VarDate;
                end;
                if ProfessionalQualificationObj.Get('certificate_no', ProfessionalQualificationToken) then begin
                    if not ProfessionalQualificationToken.AsValue().IsNull then
                        ApplicantProfessionalQualification."Certificate No" := ProfessionalQualificationToken.AsValue().AsText();
                end;
                ApplicantProfessionalQualification.insert(true);
            end;
        end;
        if ResultObj.get('memberships', ResultToken) then begin
                ApplicantMembershipb.Reset();
                ApplicantMembershipb.SetRange("Applicant No.", ProfileNo);
                if ApplicantMembershipb.FindSet() then
                    ApplicantMembershipb.DeleteAll;
            MembershipsArr := ResultToken.AsArray();
            foreach MembershipToken in MembershipsArr do begin
                ApplicantMembership.init();
                ApplicantMembership."Applicant No." := ProfileNo;
                MembershipObj := MembershipToken.AsObject();
                if MembershipObj.Get('body', MembershipToken) then begin
                    if not MembershipToken.AsValue().IsNull then
                        ApplicantMembership.Validate("Membership Body", MembershipToken.AsValue().AsText());
                end;
                if MembershipObj.Get('category', MembershipToken) then begin
                    if not MembershipToken.AsValue().IsNull then
                        ApplicantMembership.Validate("Membership Category", MembershipToken.AsValue().AsText());
                end;
                if MembershipObj.Get('membership_no', MembershipToken) then begin
                    if not MembershipToken.AsValue().IsNull then
                        ApplicantMembership."Membership No" := MembershipToken.AsValue().AsText();
                end;
                ApplicantMembership.insert(true);
            end;
        end;
        end;
        ApplicantProfile.modify;
        Commit;
        // Clear(ResArr);
        // Clear(ResObj);
        // ResObj.Add('Success', 'Profile updated successfully');
        // ResArr.Add(ResObj);
        // ResArr.WriteTo(ResText);
        // exit(ResText);

    end;
}

