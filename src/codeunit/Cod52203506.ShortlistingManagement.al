codeunit 52203506 "Shortlisting Management"
{
    trigger OnRun()
    begin
    end;
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling Ext", OnbeforeSendShortlistingCommitteeForApproval, '', false, false)]
     local procedure OnbeforeSendShortlistingCommitteeForApproval(var ShortlistingCommittee: Record "Shortlisting Committee")
     var
     ShortlistingMembers: Record "Shortlisting Members";
    begin
        ShortlistingCommittee.CalcFields("No. of Members");
        if ShortlistingCommittee."Requisition No" = '' then
            Error('Shortlisting Committee %1 is not linked to any Job Requisition', ShortlistingCommittee.No);
        if ShortlistingCommittee."No. of Members" = 0 then
            Error('Shortlisting Committee %1 has no members', ShortlistingCommittee.No);
        ShortlistingMembers.Reset();
        ShortlistingMembers.SetRange("ShortList No", ShortlistingCommittee.No);
        ShortlistingMembers.SetRange(Role, ShortlistingMembers.Role::Chairperson);
        if not ShortlistingMembers.FindFirst() then
            Error('There is no Chairperson for the Shortlisting Committee %1', ShortlistingCommittee.No);
        ShortlistingMembers.Reset();
        ShortlistingMembers.SetRange("ShortList No", ShortlistingCommittee.No);
        ShortlistingMembers.SetRange(Role, ShortlistingMembers.Role::Secretary);
        if not ShortlistingMembers.FindFirst() then
            Error('There is no Secretary for the Shortlisting Committee %1', ShortlistingCommittee.No);
    end;

     procedure CheckExperience(JobRequisition: Record "Job Requisition")
    var
        JobApplication: Record "Job Applications";
        StageShortlist: Record "R. Shortlisting Criteria";
        JobExperience: Decimal;
        ShortlistingLines: Record "R. Shortlisting Criteria";
        JobAppExperience: Record "Job Applicant Work Experience";
    begin
        JobApplication.Reset();
        JobApplication.SetRange("Requisition No", JobRequisition."Requisition No");
        JobApplication.Setfilter("Job Application status",'<>%1' ,JobApplication."Job Application status"::Unsuccessful);
        if JobApplication.FindSet() then begin
            repeat
                JobAppExperience.Reset();
                JobAppExperience.SetRange("Job Application No", JobApplication."No.");
                if JobAppExperience.FindSet() then begin
                    repeat
                        JobExperience := 0;
                        IF JobAppExperience."Currently Working Here" = true then
                            JobAppExperience."End Date" := WorkDate();
                        if (JobAppExperience."Start Date" <> 0D) and (JobAppExperience."End Date" <> 0D) then
                            JobExperience := JobAppExperience."End Date" - JobAppExperience."Start Date";
                        JobExperience := JobExperience + (JobAppExperience."End Date" - JobAppExperience."Start Date");
                    until JobAppExperience.Next() = 0;
                  
                   
                end;
            until JobApplication.Next() = 0;
        end;
    end;

    procedure InitializeShortlistingStage(ShortlistNo: Code[20]; StageCode: Code[20])
    var
    ShortlistingCommittee: Record "Shortlisting Committee";
    begin
        CheckNonClosedShortlistingStages(ShortlistNo, StageCode);
        ShortlistingCommittee.Reset();
        ShortlistingCommittee.SetRange(No, ShortlistNo);
        if  ShortlistingCommittee.FindFirst() then
        InitializeShortlistingStage(ShortlistingCommittee."Requisition No", ShortlistNo, StageCode);
    end;

    local procedure InitializeShortlistingStage(RequisitionNo:Code[20];ShortlistNo: Code[20]; StageCode: Code[20])
    var
        ShortlistMemberEntries: Record "Shortlist Member Entries";
        JobApplication: Record "Job Applications";
        ShortlistingMembers: Record "Shortlisting Members";
        ShortlistingMembersb: Record "Shortlisting Members";
        ShortlistMemberEntriesb: Record "Shortlist Member Entries";
        ShortlistingCommittee: Record "Shortlisting Committee";
        ShortlistingCriteria: Record "R. Shortlisting Criteria";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        ShortlistingCriteria.Reset();
        ShortlistingCriteria.SetRange("Shortlist No.", ShortlistNo);
        ShortlistingCriteria.SetRange("Stage Code", StageCode);
        ShortlistingCriteria.FindFirst();
        if ShortlistingCriteria."Unsuccessful Reason" ='' then
        Error('Please enter the unsuccessful reason message for the shortlisting stage %1 for Job Requisition %2', StageCode, RequisitionNo);
        if ShortlistingCriteria.Initialized then
            if ConfirmManagement.GetResponseOrDefault(StrSubstNo('Shortlisting Stage %1 for Job Requisition %2 is already initialized. Do you want to re-initialize it?', true, StageCode, RequisitionNo), false) then begin
                ReinitializingShortlistingStage(ShortlistNo, StageCode);
                exit;
    end
            else
            exit;
        if ShortlistingCommittee.Get(ShortlistNo) then begin
          if ShortlistingCommittee."Approval Status" <> ShortlistingCommittee."Approval Status"::Approved then
            Error('Shortlisting Committee %1 is not approved', ShortlistNo);
  
        end else
            Error('Shortlisting Committee %1 does not exist', ShortlistNo);
        ShortlistMemberEntriesb.Reset();
        ShortlistMemberEntriesb.SetRange("Shortlist No", ShortlistNo);
        ShortlistMemberEntriesb.SetRange("Stage Code", StageCode);
        if ShortlistMemberEntriesb.FindSet() then begin
           ShortlistMemberEntriesb.DeleteAll();
        end;
        ShortlistingMembers.Reset();
        ShortlistingMembers.SetRange("ShortList No", ShortlistNo);
        if ShortlistingMembers.FindSet() then begin
            repeat
            JobApplication.Reset();
            JobApplication.SetRange("Requisition No", RequisitionNo);
            JobApplication.SetFilter("Job Application status", '<>%1', JobApplication."Job Application status"::Unsuccessful);
            if JobApplication.FindSet() then begin
                repeat
                    ShortlistMemberEntries.Init();
                    ShortlistMemberEntries."Shortlist No" := ShortlistNo;
                    ShortlistMemberEntries."Application No" := JobApplication."No.";
                    ShortlistMemberEntries."Profile No" := JobApplication."Profile No";
                    ShortlistMemberEntries."Member No" := ShortlistingMembers."Commitee No";
                    ShortlistMemberEntries."Member Name" := ShortlistingMembers."Employee Name";
                    ShortlistMemberEntries."Applicant Name" := JobApplication.FullName();
                    ShortlistMemberEntries."Position Description" := JobApplication."Job Description";
                    ShortlistMemberEntries.Status := ShortlistMemberEntries.Status::New;
                    ShortlistMemberEntries."Stage Code" := StageCode;
                    if not ShortlistMemberEntries.Insert() then
                        Error('Error inserting Shortlist Member Entry for %1', JobApplication.FullName());
                until JobApplication.Next() = 0;
            end;
            until ShortlistingMembers.Next() = 0;
        end;
        
            ShortlistingCriteria.Initialized := true;
            ShortlistingCriteria.Modify(true);
    end;

    local procedure ReinitializingShortlistingStage(ShortlistNo: Code[20]; StageCode: Code[20])
    var
        ShortlistMemberEntriesb: Record "Shortlist Member Entries";
        JobApplication: Record "Job Applications";
        ShortlistedEntries: Record "Shortlist Member Entries";
    begin
        ShortlistMemberEntriesb.Reset();
        ShortlistMemberEntriesb.SetRange("Shortlist No", ShortlistNo);
        ShortlistMemberEntriesb.SetRange("Stage Code", StageCode);
        if ShortlistMemberEntriesb.FindSet() then begin
            repeat
                ShortlistMemberEntriesb."Status" := ShortlistMemberEntriesb.Status::New;
                ShortlistMemberEntriesb."Rejection Comments" := '';
                ShortlistMemberEntriesb.Modify(true);
            until ShortlistMemberEntriesb.Next() = 0;
        end;
        ShortlistedEntries.Reset();
        ShortlistedEntries.SetRange("Shortlist No", ShortlistNo);
        ShortlistedEntries.SetRange("Stage Code", StageCode);
        if ShortlistedEntries.FindSet() then begin
            repeat
                JobApplication.Reset();
                JobApplication.SetRange("No.", ShortlistedEntries."Application No");
                if JobApplication.FindFirst() then begin
                    JobApplication."Job Application status" := JobApplication."Job Application status"::Shortlisted;
                    JobApplication."Unsuccessful Reason" := '';
                    JobApplication.Modify(true);
                end;
            until ShortlistedEntries.Next() = 0;
        end;
    end;

    Procedure Shortlist(ShortlistNo: Code[20]; StageCode: Code[20])
    var
    ShortlistingCriteria: Record "R. Shortlisting Criteria";
    userSetup:Record "User Setup";
    ShortlistingMembers: Record "Shortlisting Members";
    begin

        ShortlistingCriteria.Reset();
        ShortlistingCriteria.SetRange("Shortlist No.", ShortlistNo);
        ShortlistingCriteria.SetRange("Stage Code", StageCode);
        if ShortlistingCriteria.FindFirst() then begin
            case ShortlistingCriteria."Qualification Type" of 
            ShortlistingCriteria."Qualification Type"::Academic:
            begin
                CheckAcademicQualification(ShortlistingCriteria);
            end;
            ShortlistingCriteria."Qualification Type"::Professional:
            begin
                CheckProfessionalQualification(ShortlistingCriteria);
            end;
            ShortlistingCriteria."Qualification Type"::Membership:
            begin
                CheckMembership(ShortlistingCriteria);
            end;
            ShortlistingCriteria."Qualification Type"::"Affirmative Action":
            begin
                CheckAffirmativeAction(ShortlistingCriteria);
            end;
            ShortlistingCriteria."Qualification Type"::Experience:
            begin
                CheckExperience(ShortlistingCriteria);
            end;
            end;
            ShortlistingCriteria.Modify(true);
        end;
    end;
    /************************************Academic Qualification Shortlisting Logic Starts Here*********************************/
    local Procedure CheckAcademicQualification(ShortlistingCriteria: Record "R. Shortlisting Criteria")
    var
    ShortlistMemberEntries: Record "Shortlist Member Entries";
    JobApplicationQualification: Record "Job Application Qualification";
    RequiredLevel: Integer;
    ApplicantLevel: Integer;
    Successful: Boolean;
    begin
       ShortlistMemberEntries.Reset();
       ShortlistMemberEntries.SetRange("Shortlist No", ShortlistingCriteria."Shortlist No.");
       ShortlistMemberEntries.SetRange("Stage Code", ShortlistingCriteria."Stage Code");
        ShortlistMemberEntries.SetFilter(Status, '<>%1', ShortlistMemberEntries.Status::"Not Shortlisted");
       if ShortlistMemberEntries.FindSet() then begin
        repeat
        if ShortlistingCriteria.Level <> '' then begin
            RequiredLevel := GetEducationLevelSequence(ShortlistingCriteria.Level);
            ApplicantLevel := GetHighestEducationLevel(ShortlistMemberEntries."Application No");
            if ApplicantLevel < RequiredLevel then begin
                    // MarkAsUnsuccessful(ShortlistMemberEntries."Application No", StrSubstNo('Applicant does not meet the required academic qualification level %1',  ShortlistingCriteria.Level));
                    Successful := false;
            end
            else
                Successful := true;
            end;
            if Successful then begin
               //Check Academic field 
               if ShortlistingCriteria.Qualification <> '' then begin
                if not HasSector(ShortlistMemberEntries."Application No", GetSector(ShortlistingCriteria.Qualification)) then begin
                        // MarkAsUnsuccessful(ShortlistMemberEntries."Application No", StrSubstNo('Applicant does not have the required academic qualification %1', ShortlistingCriteria.Qualification));
                        Successful := false;
                end;
               end;
            end;
            if Successful then begin
                ShortlistMemberEntries."Status" := ShortlistMemberEntries.Status::Shortlisted;
                ShortlistMemberEntries.Modify();
            end
            else begin
                ShortlistMemberEntries."Status" := ShortlistMemberEntries.Status::"Not Shortlisted";
                ShortlistMemberEntries."Rejection Comments" := StrSubstNo('Applicant does not meet the required academic qualification %1', ShortlistingCriteria.Qualification);
                ShortlistMemberEntries.Modify();
        end;
        until ShortlistMemberEntries.Next() = 0;
       end;
    end;
local procedure GetHighestEducationLevel(ApplicationNo: Code[20])Level: Integer
var
JobApplicationQualification: Record "Job Application Qualification";
CurrLevel:Integer;
EdLevel: Integer;

    begin
        EdLevel := 0;
        JobApplicationQualification.Reset();
        JobApplicationQualification.SetRange("Job Application No", ApplicationNo);
        if JobApplicationQualification.FindSet() then begin
            repeat
                CurrLevel := GetEducationLevelSequence(JobApplicationQualification.Level);
                if EdLevel < CurrLevel then
                    EdLevel := CurrLevel;
            until JobApplicationQualification.Next() = 0;
        end;
        exit(EdLevel);
    end;

    local Procedure HasSector(ApplicationNo: Code[20];Sector:Text[50]): Boolean
    var
    JobApplicationQualification: Record "Job Application Qualification";
    begin
        JobApplicationQualification.Reset();
        JobApplicationQualification.SetRange("Job Application No", ApplicationNo);
        JobApplicationQualification.SetRange(Sector, Sector);
        if JobApplicationQualification.FindFirst() then
            exit(true);
        exit(false);
    end;
    local Procedure GetSector(Qualification: Text[150]): Text[50]
    var
    AcademicQualification: Record "Academic Qualification";
    begin
        AcademicQualification.Reset();
        AcademicQualification.SetRange(Qualification, Qualification);
        if AcademicQualification.FindFirst() then
            exit(AcademicQualification."Academic Sector");
        exit('');
    end;
    
    local Procedure GetEducationLevelSequence(Level: Text[50]): Integer
    var
        EducationLevel: Record "Education Level";
    begin
        if Level = '' then
            exit(0);
        EducationLevel.Reset();
        EducationLevel.SetRange(Level, Level);
        if EducationLevel.FindFirst() then
            exit(EducationLevel.Sequence);
        exit(0);
    end;
    /************************************Academic Qualification Shortlisting Logic Ends Here*********************************/
    /************************************Professional Qualification Shortlisting Logic Starts Here*********************************/
    local Procedure CheckProfessionalQualification(ShortlistingCriteria: Record "R. Shortlisting Criteria")
    var
        ShortlistMemberEntries: Record "Shortlist Member Entries";
        JobApplicationProfQualification: Record "Job App Prof Qualification";
        Successful: Boolean;
    begin
        ShortlistMemberEntries.Reset();
        ShortlistMemberEntries.SetRange("Shortlist No", ShortlistingCriteria."Shortlist No.");
        ShortlistMemberEntries.SetRange("Stage Code", ShortlistingCriteria."Stage Code");
        ShortlistMemberEntries.SetFilter(Status, '<>%1', ShortlistMemberEntries.Status::"Not Shortlisted");
        if ShortlistMemberEntries.FindSet() then begin
            repeat
                if ShortlistingCriteria.Qualification <> '' then begin
                    JobApplicationProfQualification.Reset();
                    JobApplicationProfQualification.SetRange("Job Application No", ShortlistMemberEntries."Application No");
                    JobApplicationProfQualification.SetRange(Qualification, ShortlistingCriteria.Qualification);
                    if not JobApplicationProfQualification.FindFirst() then begin
                        //MarkAsUnsuccessful(ShortlistMemberEntries."Application No", StrSubstNo('Applicant does not have the required professional qualification %1', ShortlistingCriteria.Qualification));
                        Successful := false;
                    end else
                        Successful := true;
                    if Successful then begin
                        ShortlistMemberEntries."Status" := ShortlistMemberEntries.Status::Shortlisted;
                        ShortlistMemberEntries.Modify();
                    end
                    else begin
                        ShortlistMemberEntries."Status" := ShortlistMemberEntries.Status::"Not Shortlisted";
                        ShortlistMemberEntries."Rejection Comments" := StrSubstNo('Applicant does not have the required professional qualification %1', ShortlistingCriteria.Qualification);
                        ShortlistMemberEntries.Modify();
                    end;
                end;
            until ShortlistMemberEntries.Next() = 0;
        end;
    end; 
    /************************************Professional Qualification Shortlisting Logic Ends Here*********************************/
    /************************************Membership Shortlisting Logic Starts Here*********************************/
    local Procedure CheckMembership(ShortlistingCriteria: Record "R. Shortlisting Criteria")
    var
        ShortlistMemberEntries: Record "Shortlist Member Entries";
        JobApplicationMembership: Record "Job Applicant Membership";
        Successful: Boolean;
        begin
            ShortlistMemberEntries.Reset();
            ShortlistMemberEntries.SetRange("Shortlist No", ShortlistingCriteria."Shortlist No.");
            ShortlistMemberEntries.SetRange("Stage Code", ShortlistingCriteria."Stage Code");
        ShortlistMemberEntries.SetFilter(Status, '<>%1', ShortlistMemberEntries.Status::"Not Shortlisted");
            if ShortlistMemberEntries.FindSet() then begin
                repeat
                    if ShortlistingCriteria.Qualification <> '' then begin
                        JobApplicationMembership.Reset();
                        JobApplicationMembership.SetRange("Application No.", ShortlistMemberEntries."Application No");
                        JobApplicationMembership.SetRange("Membership Body", ShortlistingCriteria.Qualification);
                        if not JobApplicationMembership.FindFirst() then begin
                            //MarkAsUnsuccessful(ShortlistMemberEntries."Application No", StrSubstNo('Applicant does not have the required membership %1', ShortlistingCriteria.Qualification));
                            Successful := false;
                        end else
                            Successful := true;

                        if Successful then begin
                        //Check Membership Level
                        if ShortlistingCriteria.Level <> '' then begin
                            JobApplicationMembership.Reset();
                            JobApplicationMembership.SetRange("Application No.", ShortlistMemberEntries."Application No");
                            JobApplicationMembership.SetRange("Membership Category", ShortlistingCriteria.Level);
                            if not JobApplicationMembership.FindFirst() then begin
                                    // MarkAsUnsuccessful(ShortlistMemberEntries."Application No", StrSubstNo('Applicant does not have the required membership level %1', ShortlistingCriteria.Level));
                                    Successful := false;
                            end;
                        end;
                    end;
                        if Successful then begin
                            ShortlistMemberEntries."Status" := ShortlistMemberEntries.Status::Shortlisted;
                            ShortlistMemberEntries.Modify();
                        end
                        else begin
                            ShortlistMemberEntries."Status" := ShortlistMemberEntries.Status::"Not Shortlisted";
                            ShortlistMemberEntries."Rejection Comments" := StrSubstNo('Applicant does not have the required membership %1', ShortlistingCriteria.Qualification);
                            ShortlistMemberEntries.Modify();
                        end;
                    end;
                until ShortlistMemberEntries.Next() = 0;
            end;
        end;
    /************************************Membership Shortlisting Logic Ends Here*********************************/
    /************************************Experience Shortlisting Logic Starts Here*********************************/
    local Procedure CheckExperience(ShortlistingCriteria: Record "R. Shortlisting Criteria")
    var
        ShortlistMemberEntries: Record "Shortlist Member Entries";
        JobApplicationExperience: Record "Job Applicant Work Experience";
        Successful: Boolean;
        JobExperience: Decimal;
        RequiredExperience: Decimal;
    begin
        if ShortlistingCriteria.Qualification = '' then
            exit; // No experience required if qualification is not specified
        JobExperience := 0;
        RequiredExperience := RequiredExperience(ShortlistingCriteria.Qualification);
        if RequiredExperience = 0 then
            exit; // No valid experience requirement specified
        ShortlistMemberEntries.Reset();
        ShortlistMemberEntries.SetRange("Shortlist No", ShortlistingCriteria."Shortlist No.");
        ShortlistMemberEntries.SetRange("Stage Code", ShortlistingCriteria."Stage Code");
        ShortlistMemberEntries.SetFilter(Status, '<>%1', ShortlistMemberEntries.Status::"Not Shortlisted");
        if ShortlistMemberEntries.FindSet() then begin
            repeat
                JobApplicationExperience.Reset();
                JobApplicationExperience.SetRange("Job Application No", ShortlistMemberEntries."Application No");
                if JobApplicationExperience.FindSet() then begin
                    repeat
                        if JobApplicationExperience."Currently Working Here" = true then
                            JobApplicationExperience."End Date" := WorkDate();
                        if (JobApplicationExperience."Start Date" <> 0D) and (JobApplicationExperience."End Date" <> 0D) then
                            JobExperience := JobApplicationExperience."End Date" - JobApplicationExperience."Start Date";
                        JobExperience := JobExperience + (JobApplicationExperience."End Date" - JobApplicationExperience."Start Date");
                    until JobApplicationExperience.Next() = 0;
                   if JobExperience < RequiredExperience then begin
                        //MarkAsUnsuccessful(ShortlistMemberEntries."Application No", StrSubstNo('Applicant does not meet the required experience of %1 years',ShortlistingCriteria.Qualification));
                        Successful := false;
                    end else
                        Successful := true;
                    if Successful then begin
                        ShortlistMemberEntries."Status" := ShortlistMemberEntries.Status::Shortlisted;
                    end
                    else begin
                        ShortlistMemberEntries."Status" := ShortlistMemberEntries.Status::"Not Shortlisted";
                        ShortlistMemberEntries."Rejection Comments" := StrSubstNo('Applicant does not meet the required experience of %1 years', ShortlistingCriteria.Qualification);
                    end;
                end;
                ShortlistMemberEntries.Modify();
            until ShortlistMemberEntries.Next() = 0;
        end;
    end;

    local Procedure RequiredExperience(Qualification: Text[150]): Decimal
    var
    Experience:Decimal;
    begin
        Experience := 0;
        if Qualification = '' then
            exit(0);
       if Evaluate(Experience, Qualification) then
        exit(Experience)
        else
        Exit(0);
    end;

    local Procedure DaysToYears(Days: Decimal): Decimal
    var
        DaysInYear: Decimal;
    begin
        DaysInYear := 365.25; // Average days in a year considering leap years
        exit(Days / DaysInYear);
    end;
    /************************************Experience Shortlisting Logic Ends Here*********************************/
    /************************************Affirmative Action Shortlisting Logic Starts Here*********************************/
    local Procedure CheckAffirmativeAction(ShortlistingCriteria: Record "R. Shortlisting Criteria")
    var
        ShortlistMemberEntries: Record "Shortlist Member Entries";
        JobApplication: Record "Job Applications";
        Successful: Boolean;
        ActionType: Enum "Affirmative Action Type";
    begin
        ActionType := AffirmativeActionType(ShortlistingCriteria.Qualification);
        if ActionType = ActionType::" " then
            exit; // No affirmative action required
        ShortlistMemberEntries.Reset();
        ShortlistMemberEntries.SetRange("Shortlist No", ShortlistingCriteria."Shortlist No.");
        ShortlistMemberEntries.SetRange("Stage Code", ShortlistingCriteria."Stage Code");
        ShortlistMemberEntries.SetFilter(Status, '<>%1', ShortlistMemberEntries.Status::"Not Shortlisted");
        if ShortlistMemberEntries.FindSet() then begin
            repeat
                case ActionType of
                ActionType::County:
                begin
                    if not CheckCounty(ShortlistMemberEntries."Application No", ShortlistingCriteria.Level) then begin
                            // MarkAsUnsuccessful(ShortlistMemberEntries."Application No", StrSubstNo('Applicant does not come from the desired county %1', ShortlistingCriteria.Level));
                            Successful := false;
                    end else
                        Successful := true;
                end;
                ActionType::"Sub County":
                begin
                    if not CheckSubCounty(ShortlistMemberEntries."Application No", ShortlistingCriteria.Level) then begin
                            //MarkAsUnsuccessful(ShortlistMemberEntries."Application No", StrSubstNo('Applicant does not come from the desired sub-county %1', ShortlistingCriteria.Level));
                            Successful := false;
                    end else
                        Successful := true;
                end;
                ActionType::Disability:
                begin
                    if not CheckDisability(ShortlistMemberEntries."Application No") then begin
                            // MarkAsUnsuccessful(ShortlistMemberEntries."Application No", 'Applicant does not have a disability');
                            Successful := false;
                    end else
                        Successful := true;
                end;
                ActionType::Ethnicity:
                begin
                    if not CheckEthnicity(ShortlistMemberEntries."Application No", ShortlistingCriteria.Qualification) then begin
                            //MarkAsUnsuccessful(ShortlistMemberEntries."Application No", StrSubstNo('Applicant does not belong to the desired Ethnicity %1', ShortlistingCriteria.Qualification));
                            Successful := false;
                    end else
                        Successful := true;
                end;
                ActionType::Gender:
                begin
                    if not CheckGender(ShortlistMemberEntries."Application No", ShortlistingCriteria.Qualification) then begin
                            // MarkAsUnsuccessful(ShortlistMemberEntries."Application No", StrSubstNo('Applicant does not have the desired Gender %1', ShortlistingCriteria.Qualification));
                            Successful := false;
                    end else
                        Successful := true;
                end;
                end;
                if Successful then begin
                    ShortlistMemberEntries."Status" := ShortlistMemberEntries.Status::Shortlisted;
                end
                else begin
                    ShortlistMemberEntries."Status" := ShortlistMemberEntries.Status::"Not Shortlisted";
                    ShortlistMemberEntries."Rejection Comments" := StrSubstNo('Applicant does not meet the required affirmative action criteria %1', ShortlistingCriteria.Qualification);
                end;
                ShortlistMemberEntries.Modify();
            until ShortlistMemberEntries.Next() = 0;
        end;
    end;

    local Procedure CheckGender(ApplicationNo: Code[20];Gender: Text[50]): Boolean
    var
        JobApplication: Record "Job Applications";
    begin
        JobApplication.Reset();
        JobApplication.SetRange("No.", ApplicationNo);
        if JobApplication.FindFirst() then begin
            if Format(JobApplication.Gender) = Gender then
                exit(true);
        end;
        exit(false);
    end;
    local Procedure CheckEthnicity(ApplicationNo: Code[20];Ethnicity:Text[50]): Boolean
    var
        JobApplication: Record "Job Applications";
    begin
        JobApplication.Reset();
        JobApplication.SetRange("No.", ApplicationNo);
        JobApplication.SetFilter(Ethnicity,Ethnicity);
        if JobApplication.FindFirst() then
            exit(true);
    end;
    local Procedure CheckDisability(ApplicationNo: Code[20]): Boolean
    var
        JobApplication: Record "Job Applications";
    begin
        JobApplication.Reset();
        JobApplication.SetRange("No.", ApplicationNo);
        JobApplication.SetRange(Disabled, true);
        if JobApplication.FindFirst() then
            exit(true);
        exit(false);
    end;
    local Procedure CheckSubCounty(ApplicationNo: Code[20]; SubCounty: Text[50]): Boolean
    var
        JobApplication: Record "Job Applications";
    begin
        JobApplication.Reset();
        JobApplication.SetRange("No.", ApplicationNo);
        JobApplication.Setfilter("Sub County", SubCounty);
        if JobApplication.FindFirst() then
            exit(true);
        exit(false);
    end;
    local Procedure CheckCounty(ApplicationNo: Code[20]; County: Text[50]): Boolean
    var
        JobApplication: Record "Job Applications";
    begin
        JobApplication.Reset();
        JobApplication.SetRange("No.", ApplicationNo);
        JobApplication.Setfilter("County", County);
        if JobApplication.FindFirst() then
            exit(true);
        exit(false);
    end;

    local Procedure AffirmativeActionType("Affirmative Action": Text[100]): Enum "Affirmative Action Type"
    var
    AffirmativeAction: Record "Affirmative Action";
    begin
        AffirmativeAction.Reset();
        AffirmativeAction.SetRange("Affirmative Action", "Affirmative Action");
        if AffirmativeAction.FindFirst() then
            exit(AffirmativeAction.Type);
    end;
    /************************************Affirmative Action Shortlisting Logic Ends Here*********************************/

    procedure ConsolidateShortlistingStage(ShortlistNo: Code[20]; StageCode: Code[20])
    Var
        ShortlistMemberEntries: Record "Shortlist Member Entries";
        ShortlistedEntries: Decimal;
        UnsuccessfulEntries: Decimal;
        JobApplication: Record "Job Applications";
        ShortlistingCommittee: Record "Shortlisting Committee";
        Treshold: Decimal;
        ShortlistingCriteria: Record "R. Shortlisting Criteria";
        ShortlistedCandidates: Integer;
        NonShortlistedCandidates: Integer;
        TotalCandidates: Integer;
        ShortlistingStatus: Enum "Shortlisting Status";
        ShortlistingEntries: Record "Shortlisting Entries";
        ShortlistingEntriesb: Record "Shortlisting Entries";
        RequisitionNo: Code[20];
    begin
        ShortlistingCommittee.Reset();
        ShortlistingCommittee.SetRange(No, ShortlistNo);
        if ShortlistingCommittee.FindFirst() then begin
            if ShortlistingCommittee."Approval Status" <> ShortlistingCommittee."Approval Status"::Approved then
                Error('Shortlisting Committee %1 is not approved', ShortlistNo);
            Treshold := ShortlistingCommittee.Treshold;
            RequisitionNo := ShortlistingCommittee."Requisition No";
            if Treshold = 0 then
                Error('Shortlisting Committee %1 has not set the shortlisting treshold', ShortlistNo);
        end else
            Error('Shortlisting Committee %1 does not exist', ShortlistNo);
        TotalCandidates := 0;
        ShortlistedCandidates := 0;
        NonShortlistedCandidates := 0;
        JobApplication.Reset();
        JobApplication.SetRange("Requisition No", RequisitionNo);
        JobApplication.Setfilter("Job Application status", '<>%1', JobApplication."Job Application status"::Unsuccessful);
        if JobApplication.FindSet() then begin
            repeat
                ShortlistMemberEntries.Reset();
                ShortlistMemberEntries.SetRange("Shortlist No", ShortlistNo);
                ShortlistMemberEntries.SetRange("Stage Code", StageCode);
                ShortlistMemberEntries.SetRange("Application No", JobApplication."No.");
                if ShortlistMemberEntries.FindSet() then begin
                    ShortlistedEntries := 0;
                    UnsuccessfulEntries := 0;
                    repeat
                        case ShortlistMemberEntries.Status of
                            ShortlistMemberEntries.Status::Shortlisted:
                                ShortlistedEntries += 1;
                            ShortlistMemberEntries.Status::"Not Shortlisted":
                                UnsuccessfulEntries += 1;
                        end;
                    until ShortlistMemberEntries.Next() = 0;
                    if ShortlistedEntries >= Treshold then begin
                        JobApplication."Job Application status" := JobApplication."Job Application status"::Shortlisted;
                        ShortlistingStatus := ShortlistingStatus::Shortlisted;
                        JobApplication.Modify(true);
                        ShortlistedCandidates += 1;
                    end else begin
                        JobApplication."Job Application status" := JobApplication."Job Application status"::Unsuccessful;
                        ShortlistingStatus := ShortlistingStatus::"Not Shortlisted";
                        JobApplication."Unsuccessful Reason" := GetUnsuccessfulReason(ShortlistNo, StageCode);
                        NonShortlistedCandidates += 1;
                    end;
                    ShortlistingEntriesb.Reset();
                    ShortlistingEntriesb.SetRange("Shortlist No.", ShortlistNo);
                    ShortlistingEntriesb.SetRange("Stage Code", StageCode);
                    ShortlistingEntriesb.SetRange("Application No.", JobApplication."No.");
                    if ShortlistingEntriesb.FindFirst() then begin
                        ShortlistingEntriesb."Shortlisting Status" := ShortlistingStatus;
                        ShortlistingEntriesb."Shortlisting Entries" := ShortlistedEntries;
                        ShortlistingEntriesb."Non-Shortlist Entries" := UnsuccessfulEntries;
                        ShortlistingEntriesb.Modify(true);
                    end else begin

                        ShortlistingEntries.Init();
                        ShortlistingEntries."Shortlist No." := ShortlistNo;
                        ShortlistingEntries."Stage Code" := StageCode;
                        ShortlistingEntries."Application No." := JobApplication."No.";
                        ShortlistingEntries."Shortlisting Status" := ShortlistingStatus;
                        ShortlistingEntries."Shortlisting Entries" := ShortlistedEntries;
                        ShortlistingEntries."Non-Shortlist Entries" := UnsuccessfulEntries;
                        ShortlistingEntries.Insert();
                    end;
                    TotalCandidates += 1;
                    JobApplication.Modify(true);

                end;
            until JobApplication.Next() = 0;
        end;
        ShortlistingCriteria.Reset();
        ShortlistingCriteria.SetRange("Shortlist No.", ShortlistNo);
        ShortlistingCriteria.SetRange("Stage Code", StageCode);
        if ShortlistingCriteria.FindFirst() then begin
            ShortlistingCriteria.Completed := true;
            ShortlistingCriteria."Shortlisted Candidates" := ShortlistedCandidates;
            ShortlistingCriteria."Non Shortlisted Candidates" := NonShortlistedCandidates;
            ShortlistingCriteria."Total Candidates" := TotalCandidates;
            ShortlistingCriteria.Modify(true);
        end;
    end;

    local procedure GetUnsuccessfulReason(ShortListNo: Code[20]; StageCode: Code[20]): Text[100]
    var
        ShortlistingCriteria: Record "R. Shortlisting Criteria";
    begin
        ShortlistingCriteria.Reset();
        ShortlistingCriteria.SetRange("Shortlist No.", ShortListNo);
        ShortlistingCriteria.SetRange("Stage Code", StageCode);
        if ShortlistingCriteria.FindFirst() then begin
            exit(ShortlistingCriteria."Unsuccessful Reason");
        end;
    end;

    local Procedure MarkAsUnsuccessful(ApplicationNo: Code[20]; Reason: Text[100])
    var
    JobApplication: Record "Job Applications";
    begin
        JobApplication.Reset();
        JobApplication.SetRange("No.", ApplicationNo);
        if JobApplication.FindFirst() then begin
            JobApplication."Job Application status" := JobApplication."Job Application status"::Unsuccessful;
            JobApplication."Unsuccessful Reason" := Reason;
            JobApplication.Modify(true);
        end else
            Error('Job Application %1 does not exist', ApplicationNo);
    end;

    local procedure CheckNonClosedShortlistingStages(ShortlistNo: Code[20]; StageCode: Code[20])
    var
        ShortlistingCriteria: Record "R. Shortlisting Criteria";
    begin
        ShortlistingCriteria.Reset();
        ShortlistingCriteria.SetRange("Shortlist No.", ShortlistNo);
        ShortlistingCriteria.SetFilter("Stage Code", '<>%1', StageCode);
        ShortlistingCriteria.SetRange(Initialized, true);
        ShortlistingCriteria.SetRange(Completed, false);
        if ShortlistingCriteria.FindFirst() then begin
            Error('Shortlisting Stage %1 for Shortlisting committee %2 is not closed. Please close it before proceeding.', StageCode, ShortlistNo);
        end;
    end;

    procedure SubmitShortlistingToCEO(ShortlistingCommitteeNo: Code[20])
    var
    OrganisationManagement: Codeunit "Organisation Management";
        ShortlistingCommittee: Record "Shortlisting Committee";
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        Emp: Record Employee;
        CustomDocumentAttachment: Codeunit "Document Attachment Mgmt Ext";
        AttachmentDocumentType: Enum "Attachment Document Type";
    begin
        ShortlistingCommittee.Reset();
        ShortlistingCommittee.SetRange(No, ShortlistingCommitteeNo);
        ShortlistingCommittee.FindFirst();
        IF ShortlistingCommittee."Approval Status" <> ShortlistingCommittee."Approval Status"::Approved then
            Error('Shortlisting Committee %1 is not approved', ShortlistingCommitteeNo);
        // if not CustomDocumentAttachment.HasAttachment(ShortlistingCommittee.RecordId.TableNo, ShortlistingCommittee.No,AttachmentDocumentType::"Shortlisting Committee") then
        //     Error('Shortlisting Committee %1 does not have any attachments. Please attach the committee minutes to proceed', ShortlistingCommitteeNo);
        ShortlistingCommittee.Status := ShortlistingCommittee.Status::Submitted;
        ShortlistingCommittee.Modify(true);
        NotifyCEOOnShortlistingSubmission(ShortlistingCommittee);
    end;

    local Procedure NotifyCEOOnShortlistingSubmission(ShortlistingCommittee: Record "Shortlisting Committee")
    var
        IanSoftFactory: Codeunit IanSoftFactory;
        Emp: Record Employee;
        ShortlistingReport: Report "Shortlisting Report";
        Subject: Text;
        Body: Text;
         RecRef: RecordRef;
         Outs: OutStream;
        fref: FieldRef;
        DocStream: InStream;
        RecRefb: RecordRef;
        Outsb: OutStream;
        frefb: FieldRef;
        DocStreamb: InStream;
        CCRecepient: List of [Text];
        BCCRecepient: List of [Text];
        ToRecepient: List of [Text];
        EmpHOD: Record Employee;
        EmailMessage: Codeunit "Email Message";
        UserSetup: Record "User Setup";
        Mail: Codeunit Email;
           TempBlob: Codeunit "Temp Blob";
        ShortlistingCommitteeMembers: Record "Shortlisting Members";
        OrganisationManagement: Codeunit "Organisation Management";
        CEO:Code[20];
        SNo: Integer;
        BaseUrl: Text;
        PageManagement: Codeunit "Page Management";
        PageRecRef: RecordRef;
    begin
       CEO:= OrganisationManagement.GetExecutiveHeadEmpNo();
       Emp.Get(CEO);
       if Emp."Company E-Mail" = '' then
            Error('CEO %1 does not have a company email address. Please update the employee record before proceeding', Emp.FullName());

        ToRecepient.Add(Emp."Company E-Mail");
        Subject := StrSubstNo('Shortlisting Committee %1 has been submitted for your Review and approval', ShortlistingCommittee.No);
        Body := StrSubstNo('Dear %1,<br><br>The shortlisting committee %2 has submitted their shortlisting report for your review and approval.', Emp.FullName(), ShortlistingCommittee.No);
        Body += ' Details:<br><br>Shortlisting Committee No: ' + ShortlistingCommittee.No + '<br>';
        Body += 'Requisition No: ' + ShortlistingCommittee."Requisition No" + '<br>';
        Body += 'Job Position: ' + ShortlistingCommittee."Job Description" + '<br>';
        Body += 'Requisition Reason: ' + ShortlistingCommittee."Requisition Purpose" + '<br>';
        Body += 'Committee Sitting Dates: Start Date: ' + Format(ShortlistingCommittee."Start Date") + '- End Date: ' + Format(ShortlistingCommittee."End Date") + '<br><br>';
        Body += 'Committee Members: <br><br>';
        SNo :=0;
        ShortlistingCommitteeMembers.Reset();
        ShortlistingCommitteeMembers.SetRange("ShortList No", ShortlistingCommittee.No);
        if ShortlistingCommitteeMembers.FindSet() then begin
            repeat
            SNo += 1;
                Body += Format(SNo) + '. ' + ShortlistingCommitteeMembers."Employee Name" + ' - <b>' + format(ShortlistingCommitteeMembers.Role) + '</b><br>';
            until ShortlistingCommitteeMembers.Next() = 0;
        end;

        Body += '<br><br>Attached is the shortlisting report for your review.<br>';
        PageRecRef := ShortlistingCommittee.RecordId.GetRecord();
        BaseUrl := PageManagement.GetWebUrl(PageRecRef, Page::"Shortlisting Committee Card");
        Body += 'Click here to ' + '<a href="' + BaseUrl + '">Approve</a> or ';
        Body += '<a href="' + BaseUrl + '">Reject</a> the shortlisting committee report.<br>';

        Body += IansoftFactory.GetHRMailFooter(false);
        EmailMessage.Create(ToRecepient,Subject, Body,true, CCRecepient, BCCRecepient);
        TempBlob.CreateOutStream(Outs);
        RecRef.Open(Database::"ShortListing Committee");
        fref := RecRef.field(1);
        fref.setrange(ShortlistingCommittee."No");
        Report.SaveAs(Report::"Shortlisting Report", '', ReportFormat::Pdf, Outs, RecRef);
        TempBlob.CreateInStream(DocStream);
        EmailMessage.AddAttachment(StrSubstNo('%1 Shortlisting Report.pdf', ShortlistingCommittee."No"), 'pdf', DocStream);
        //RecRef.Open(Database::"Shortlisting Committee");
        //frefb := RecRefb.field(1);
        // frefb.setrange(ShortlistingCommittee."No");
        Report.SaveAs(Report::"Detailed Shortlisting Report", '', ReportFormat::Pdf, Outs, RecRef);
        TempBlob.CreateInStream(DocStreamb);
        EmailMessage.AddAttachment(StrSubstNo('%1 Detailed Shortlisting Report.pdf', ShortlistingCommittee."No"), 'pdf', DocStreamb);
        Mail.send(EmailMessage);
        RecRef.Close();
    end;

    procedure ApproveShortlisting(CommitteeNo: Code[20])
    var
        Notificationav: Codeunit "Notification Management";
        ShortlistingCommittee: Record "Shortlisting Committee";
        ShortlistingCommitteeMembers: Record "Shortlisting Members";
         Subject: Text;
        Body: Text;
         RecRef: RecordRef;
         Outs: OutStream;
        DocStream: InStream;
        CCRecepient: List of [Text];
        BCCRecepient: List of [Text];
        ToRecepient: List of [Text];
        Emp: Record Employee;
        Chairperson: Code[20];
        IanSoftFactory: Codeunit IanSoftFactory;
        EmailMessage: Codeunit "Email Message";
        Mail: Codeunit Email;
        HRO: Record Employee;
        HRSetup: Record "Human Resources Setup";
        begin
        Clear(ToRecepient);
            Clear(CCRecepient);
            Clear(BCCRecepient);

        //Send Email to chairperson, cc secretary and members
        ShortlistingCommittee.Reset();
            ShortlistingCommittee.SetRange(No, CommitteeNo);
            if not ShortlistingCommittee.FindFirst() then
                Error('Shortlisting Committee %1 does not exist', CommitteeNo);
            if ShortlistingCommittee.Status <> ShortlistingCommittee.Status::Submitted then
                Error('Shortlisting Committee %1 is not in a state to be approved', CommitteeNo);
            ShortlistingCommittee.Status := ShortlistingCommittee.Status::Approved;
            ShortlistingCommittee.Modify();
            MoveCandidatesToInterview(ShortlistingCommittee);
            ShortlistingCommitteeMembers.Reset();
        ShortlistingCommitteeMembers.SetRange("ShortList No", CommitteeNo);
            ShortlistingCommitteeMembers.SetRange(Role, ShortlistingCommitteeMembers.Role::Chairperson);
            if ShortlistingCommitteeMembers.FindFirst() then begin
                Chairperson := ShortlistingCommitteeMembers."Commitee No";
                Emp.Get(Chairperson);
                if Emp."Company E-Mail" = '' then
                    Error('Chairperson %1 does not have a company email address. Please update the employee record before proceeding', Emp.FullName());
                ToRecepient.Add(Emp."Company E-Mail");
            end else
                Error('Shortlisting Committee %1 does not have a chairperson assigned', CommitteeNo);
            Body := StrSubstNo('Dear %1,<br><br>The shortlisting committee %2 has been approved by the CEO. The committee members are now authorized to proceed with the next process.',
                Emp.FullName(), ShortlistingCommittee.No);
            Body += '<br><br>Details:<br><br>';
            Body += 'Shortlisting Committee No: ' + ShortlistingCommittee.No + '<br>';
            Body += 'Requisition No: ' + ShortlistingCommittee."Requisition No" + '<br>';
            Body += 'Job Position: ' + ShortlistingCommittee."Job Description" + '<br>';
            Body += 'Requisition Reason: ' + ShortlistingCommittee."Requisition Purpose" + '<br>';
            Body += 'Committee Sitting Dates: Start Date: ' + Format(ShortlistingCommittee."Start Date") + '- End Date: ' + Format(ShortlistingCommittee."End Date") + '<br>';
            Body += 'Committee Members: <br>';
            if ShortlistingCommitteeMembers.FindSet() then begin
                repeat
                    Body += ShortlistingCommitteeMembers."Employee Name" + ' ' + Format(ShortlistingCommitteeMembers.Role) + '<br>';
                until ShortlistingCommitteeMembers.Next() = 0;
            end;

            Body += IanSoftFactory.GetHRMailFooter(true);
            Subject := StrSubstNo('Shortlisting Committee %1 has been approved', ShortlistingCommittee.No);
                        ShortlistingCommitteeMembers.Reset();
        ShortlistingCommitteeMembers.SetRange("ShortList No", CommitteeNo);
            ShortlistingCommitteeMembers.Setfilter(Role,'<>%1', ShortlistingCommitteeMembers.Role::Chairperson);
            if ShortListingCommitteeMembers.FindSet() then begin
                repeat
                    if ShortlistingCommitteeMembers."Employee Name" <> '' then begin
                        Emp.Get(ShortlistingCommitteeMembers."Commitee No");
                        if Emp."Company E-Mail" <> '' then
                            CCRecepient.Add(Emp."Company E-Mail");
                    end;
                until ShortlistingCommitteeMembers.Next() = 0;
            end;
        HRSetup.Get();
        if HRSetup."Recruitment HRO" <> '' then begin
            HRO.Get(HRSetup."Recruitment HRO");
            BCCRecepient.Add(HRO."Company E-Mail");
        end;
            EmailMessage.Create(ToRecepient, Subject, Body, true, CCRecepient, BCCRecepient);
            Mail.Send(EmailMessage);
        end;

        local procedure MoveCandidatesToInterview(ShortlistingCommittee: Record "Shortlisting Committee")
        var
        JobApplication: Record "Job Applications";
        begin
            JobApplication.Reset();
            JobApplication.SetRange("Requisition No",ShortlistingCommittee."Requisition No");
            JobApplication.SetRange("Job Application status",JobApplication."Job Application status"::Shortlisted);
            if JobApplication.FindSet() then begin
                repeat
                JobApplication."Job Application status" := JobApplication."Job Application status"::Interview;
                JobApplication.Modify();
                until JobApplication.Next() =0;
            end;
        end;

    Procedure RejectShortlisting(CommitteeNo: Code[20])
    var
        ShortlistingCommittee: Record "Shortlisting Committee";
        ShortlistingCommitteeMembers: Record "Shortlisting Members";
        Subject: Text;
        Body: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        Emp: Record Employee;
        ToRecepient: List of [Text];
        CCRecepient: List of [Text];
        BCCRecepient: List of [Text];
        EmailMessage: Codeunit "Email Message";
        Mail: Codeunit Email;
        ShortlistMemberEntries: Record "Shortlist Member Entries";
    begin
        Clear(ToRecepient);
        Clear(CCRecepient);
        Clear(BCCRecepient);
        //Send Email to chairperson, cc secretary and members
        ShortlistingCommittee.Reset();
        ShortlistingCommittee.SetRange(No, CommitteeNo);
        if not ShortlistingCommittee.FindFirst() then
            Error('Shortlisting Committee %1 does not exist', CommitteeNo);
        if ShortlistingCommittee.Status <> ShortlistingCommittee.Status::Submitted then
            Error('Shortlisting Committee %1 is not in a state to be rejected', CommitteeNo);
        ShortlistingCommittee.Status := ShortlistingCommittee.Status::Rejected;
        ShortlistingCommittee.Modify();
        ShortlistMemberEntries.Reset();
        ShortlistMemberEntries.SetRange("Shortlist No", CommitteeNo);
        if ShortlistMemberEntries.FindSet() then begin
            repeat
                ShortListMemberEntries."Status" := ShortlistMemberEntries.Status::Nullified;
                // ShortListMemberEntries."Rejection Comments" := 'Shortlisting Committee has been rejected by the CEO';
                ShortListMemberEntries.Modify();
            until ShortlistMemberEntries.Next() = 0;
        end;
        ShortlistingCommitteeMembers.Reset();
        ShortlistingCommitteeMembers.SetRange("ShortList No", CommitteeNo);
        ShortlistingCommitteeMembers.SetRange(Role, ShortlistingCommitteeMembers.Role::Chairperson);
        if ShortlistingCommitteeMembers.FindFirst() then begin
            Emp.Get(ShortlistingCommitteeMembers."Commitee No");
            if Emp."Company E-Mail" = '' then
                Error('Chairperson %1 does not have a company email address. Please update the employee record before proceeding', Emp.FullName());
            ToRecepient.Add(Emp."Company E-Mail");
        end else
            Error('Shortlisting Committee %1 does not have a chairperson assigned', CommitteeNo);
        Body := StrSubstNo('Dear %1,<br><br>The shortlisting committee %2 has been rejected by the CEO. The committee members are advised to review the process and resubmit for approval.',
            Emp.FullName(), ShortlistingCommittee.No);
        Body += '<br><br>Details:<br><br>';
        Body += 'Shortlisting Committee No: ' + ShortlistingCommittee.No + '<br>';
        Body += 'Requisition No: ' + ShortlistingCommittee."Requisition No" + '<br>';
        Body += 'Job Position: ' + ShortlistingCommittee."Job Description" + '<br>';
        Body += 'Requisition Reason: ' + ShortlistingCommittee."Requisition Purpose" + '<br>';
        Body += 'Committee Sitting Dates: Start Date: ' + Format(ShortlistingCommittee."Start Date") + '- End Date: ' + Format(ShortlistingCommittee."End Date") + '<br>';
        Body += 'Committee Members: <br>';
        if ShortlistingCommitteeMembers.FindSet() then begin
            repeat
                Body += ShortlistingCommitteeMembers."Employee Name" + ' ' + Format(ShortlistingCommitteeMembers.Role) + '<br>';
            until ShortlistingCommitteeMembers.Next() = 0;
        end;
        Body += IanSoftFactory.GetHRMailFooter(true);
        Subject := StrSubstNo('Shortlisting Committee %1 has been rejected', ShortlistingCommittee.No);
        ShortlistingCommitteeMembers.Reset();
        ShortlistingCommitteeMembers.SetRange("ShortList No", CommitteeNo);
        ShortlistingCommitteeMembers.Setfilter(Role,'<>%1', ShortlistingCommitteeMembers.Role::Chairperson);
        if ShortlistingCommitteeMembers.FindSet() then begin
            repeat
                if ShortlistingCommitteeMembers."Employee Name" <> '' then begin
                    Emp.Get(ShortlistingCommitteeMembers."Commitee No");
                    if Emp."Company E-Mail" <> '' then
                        CCRecepient.Add(Emp."Company E-Mail");
                end;
            until ShortlistingCommitteeMembers.Next() = 0;
        end;
        EmailMessage.Create(ToRecepient, Subject, Body, true, CCRecepient, BCCRecepient);
        Mail.Send(EmailMessage);
    end;
    /************************************Ends Shortlisting*****************************/
    /************************************Start Interviewing*********************************/

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Workflow Event Handling Ext", 'OnBeforesendInterviewCommitteeForApproval', '', false, false)]
    local procedure OnBeforesendInterviewCommitteeForApproval(var InterviewCommittee: Record "Interviewing Committee")
    var
        InterviewingMembers: Record "Interviewing Members";
        ChairExists: Boolean;
        SecretaryExists: Boolean;
    begin
        if InterviewCommittee."Approval Status" <> InterviewCommittee."Approval Status"::New then
            Error('You cannot send an Interviewing Committee that has already been sent for approval or has been approved.');
        // Check if all members have been assigned roles
        InterviewingMembers.Reset();
        InterviewingMembers.SetRange("Interview No", InterviewCommittee.No);
        if InterviewingMembers.FindSet() then begin
            ChairExists := false;
            SecretaryExists := false;
            repeat
                if InterviewingMembers.Role = InterviewingMembers.Role::Chairperson then
                    ChairExists := true;
                if InterviewingMembers.Role = InterviewingMembers.Role::Secretary then
                    SecretaryExists := true;
            until InterviewingMembers.Next() = 0;

            if not ChairExists then
                Error('You must assign a chairperson to the interview committee before sending it for approval.');
            if not SecretaryExists then
                Error('You must assign a secretary to the interview committee before sending it for approval.');
        end else
            Error('You must assign members to the interview committee before sending it for approval.');
    end;

    procedure SubmitInterviewingCommitteeToCEO(InterviewingCommitteeNo: Code[20])
    var
        OrganisationManagement: Codeunit "Organisation Management";
        InterviewingCommittee: Record "Interviewing Committee";
        Recepient: List of [Text];
        Subject: Text;
        Body: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        Emp: Record Employee;
        CustomDocumentAttachment: Codeunit "Document Attachment Mgmt Ext";
        AttachmentDocumentType: Enum "Attachment Document Type";
    begin
        InterviewingCommittee.Reset();
        InterviewingCommittee.SetRange(No, InterviewingCommitteeNo);
        InterviewingCommittee.FindFirst();
        IF InterviewingCommittee."Approval Status" <> InterviewingCommittee."Approval Status"::Approved then
            Error('Interviewing Committee %1 is not approved', InterviewingCommitteeNo);
        // if not CustomDocumentAttachment.HasAttachment(InterviewingCommittee.RecordId.TableNo, InterviewingCommittee.No, AttachmentDocumentType::"Interview Committee") then
        //     Error('Interviewing Committee %1 does not have any attachments. Please attach the committee minutes to proceed', InterviewingCommitteeNo);
        InterviewingCommittee.Status := InterviewingCommittee.Status::Submitted;
        InterviewingCommittee.Modify(true);
        NotifyCEOOnInterviewSubmission(InterviewingCommittee);
    end;

    local procedure NotifyCEOOnInterviewSubmission(InterviewingCommittee: Record "Interviewing Committee")
    var
        IanSoftFactory: Codeunit IanSoftFactory;
        Emp: Record Employee;
        InterviewingReport: Report "Interviewing Report";
        Subject: Text;
        Body: Text;
        RecRef: RecordRef;
        Outs: OutStream;
        fref: FieldRef;
        DocStream: InStream;
        RecRefb: RecordRef;
        Outsb: OutStream;
        frefb: FieldRef;
        DocStreamb: InStream;
        CCRecepient: List of [Text];
        BCCRecepient: List of [Text];
        ToRecepient: List of [Text];
        EmpHOD: Record Employee;
        EmailMessage: Codeunit "Email Message";
        UserSetup: Record "User Setup";
        Mail: Codeunit Email;
        TempBlob: Codeunit "Temp Blob";
        InterviewingCommitteeMembers: Record "Interviewing Members";
        OrganisationManagement: Codeunit "Organisation Management";
        CEO: Code[20];
        SNo: Integer;
        BaseUrl: Text;
        PageManagement: Codeunit "Page Management";
        PageRecRef: RecordRef;
    begin
        CEO := OrganisationManagement.GetExecutiveHeadEmpNo();
        Emp.Get(CEO);
        if Emp."Company E-Mail" = '' then
            Error('CEO %1 does not have a company email address. Please update the employee record before proceeding', Emp.FullName());

        ToRecepient.Add(Emp."Company E-Mail");
        Subject := StrSubstNo('Interviewing Committee %1 has been submitted for your Review and approval', InterviewingCommittee.No);
        Body := StrSubstNo('Dear %1,<br><br>The interviewing committee %2 has submitted their interview report for your review and approval.', Emp.FullName(), InterviewingCommittee.No);
        Body += ' Details:<br><br>Interviewing Committee No: ' + InterviewingCommittee.No + '<br>';
        Body += 'Requisition No: ' + InterviewingCommittee."Requisition No" + '<br>';
        Body += 'Job Position: ' + InterviewingCommittee."Job Description" + '<br>';
        Body += 'Requisition Reason: ' + InterviewingCommittee."Requisition Purpose" + '<br>';
        Body += 'Committee Sitting Dates: Start Date: ' + Format(InterviewingCommittee."Start Date") + '- End Date: ' + Format(InterviewingCommittee."End Date") + '<br><br>';
        Body += 'Committee Members: <br><br>';
        SNo := 0;
        InterviewingCommitteeMembers.Reset();
        InterviewingCommitteeMembers.SetRange("Interview No", InterviewingCommittee.No);
        if InterviewingCommitteeMembers.FindSet() then begin
            repeat
                SNo += 1;
                Body += Format(SNo) + '. ' + InterviewingCommitteeMembers."Employee Name" + ' - <b>' + format(InterviewingCommitteeMembers.Role) + '</b><br>';
            until InterviewingCommitteeMembers.Next() = 0;
        end;

        Body += '<br><br>Attached is the interview report for your review.<br>';
        PageRecRef := InterviewingCommittee.RecordId.GetRecord();
        BaseUrl := PageManagement.GetWebUrl(PageRecRef, Page::"Interviewing Committee Card");
        Body += 'Click here to ' + '<a href="' + BaseUrl + '">Approve</a> or ';
        Body += '<a href="' + BaseUrl + '">Reject</a> the interviewing committee report.<br>';

        Body += IansoftFactory.GetHRMailFooter(false);
        EmailMessage.Create(ToRecepient, Subject, Body, true, CCRecepient, BCCRecepient);
        TempBlob.CreateOutStream(Outs);
        RecRef.Open(Database::"Interviewing Committee");
        fref := RecRef.field(1);
        fref.setrange(InterviewingCommittee."No");
        Report.SaveAs(Report::"Interviewing Report", '', ReportFormat::Pdf, Outs, RecRef);
        TempBlob.CreateInStream(DocStream);
        EmailMessage.AddAttachment(StrSubstNo('%1 Interviewing Report.pdf', InterviewingCommittee."No"), 'pdf', DocStream);
        //RecRef.Open(Database::"Interviewing Committee");
        //frefb := RecRefb.field(1);
        // frefb.setrange(InterviewingCommittee."No");
        Report.SaveAs(Report::"Detailed Interview Report", '', ReportFormat::Pdf, Outs, RecRef);
        TempBlob.CreateInStream(DocStreamb);
        EmailMessage.AddAttachment(StrSubstNo('%1 Detailed Interviewing Report.pdf', InterviewingCommittee."No"), 'pdf', DocStreamb);
        Mail.send(EmailMessage);
        RecRef.Close();
    end;

    Procedure ApproveInterviewing(CommitteeNo: Code[20])
    var
        Notificationav: Codeunit "Notification Management";
        InterviewingCommittee: Record "Interviewing Committee";
        InterviewingCommitteeMembers: Record "Interviewing Members";
        Subject: Text;
        Body: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        Emp: Record Employee;
        ToRecepient: List of [Text];
        CCRecepient: List of [Text];
        BCCRecepient: List of [Text];
        EmailMessage: Codeunit "Email Message";
        Mail: Codeunit Email;
        HRO: Record Employee;
        HRSetup: Record "Human Resources Setup";
    begin
        Clear(ToRecepient);
        Clear(CCRecepient);
        Clear(BCCRecepient);

        //Send Email to chairperson, cc secretary and members
        InterviewingCommittee.Reset();
        InterviewingCommittee.SetRange(No, CommitteeNo);
        if not InterviewingCommittee.FindFirst() then
            Error('Interviewing Committee %1 does not exist', CommitteeNo);
        if InterviewingCommittee.Status <> InterviewingCommittee.Status::Submitted then
            Error('Interviewing Committee %1 is not in a state to be approved', CommitteeNo);
        InterviewingCommittee.Status := InterviewingCommittee.Status::Approved;
        InterviewingCommittee.Modify();
        InterviewingCommitteeMembers.Reset();
        InterviewingCommitteeMembers.SetRange("Interview No", CommitteeNo);
        InterviewingCommitteeMembers.SetRange(Role, InterviewingCommitteeMembers.Role::Chairperson);
        if InterviewingCommitteeMembers.FindFirst() then begin
            Emp.Get(InterviewingCommitteeMembers."Commitee No");
            if Emp."Company E-Mail" = '' then
                Error('Chairperson %1 does not have a company email address. Please update the employee record before proceeding', Emp.FullName());
            ToRecepient.Add(Emp."Company E-Mail");
        end else
            Error('Interviewing Committee %1 does not have a chairperson assigned', CommitteeNo);
        Body := StrSubstNo('Dear %1,<br><br>The interviewing committee %2 has been approved by the CEO. The committee members are now authorized to proceed with the next process.',
            Emp.FullName(), InterviewingCommittee.No);
        Body += '<br><br>Details:<br><br>';
        Body += 'Interviewing Committee No: ' + InterviewingCommittee.No + '<br>';
        Body += 'Requisition No: ' + InterviewingCommittee."Requisition No" + '<br>';
        Body += 'Job Position: ' + InterviewingCommittee."Job Description" + '<br>';
        Body += 'Requisition Reason: ' + InterviewingCommittee."Requisition Purpose" + '<br>';
        Body += 'Committee Sitting Dates: Start Date: ' + Format(InterviewingCommittee."Start Date") + '- End Date: ' + Format(InterviewingCommittee."End Date") + '<br>';
        Body += 'Committee Members: <br>';
        InterviewingCommitteeMembers.Reset();
        InterviewingCommitteeMembers.SetRange("Interview No", CommitteeNo);
        InterviewingCommitteeMembers.Setfilter(Role, '<>%1', InterviewingCommitteeMembers.Role::Chairperson);
        if InterviewingCommitteeMembers.FindSet() then begin
            repeat
                Body += InterviewingCommitteeMembers."Employee Name" + ' <b>' + Format(InterviewingCommitteeMembers.Role) + '</b><br>';
            until InterviewingCommitteeMembers.Next() = 0;
        end;
        Body += IanSoftFactory.GetHRMailFooter(true);
        Subject := StrSubstNo('Interviewing Committee %1 has been approved', InterviewingCommittee.No);
        InterviewingCommitteeMembers.Reset();
        InterviewingCommitteeMembers.SetRange("Interview No", CommitteeNo);
        InterviewingCommitteeMembers.Setfilter(Role, '<>%1', InterviewingCommitteeMembers.Role::Chairperson);
        if InterviewingCommitteeMembers.FindSet() then begin
            repeat
                if InterviewingCommitteeMembers."Employee Name" <> '' then begin
                    Emp.Get(InterviewingCommitteeMembers."Commitee No");
                    if Emp."Company E-Mail" <> '' then
                        CCRecepient.Add(Emp."Company E-Mail");
                end;
            until InterviewingCommitteeMembers.Next() = 0;
        end;
        HRSetup.Get();
        if HRSetup."Recruitment HRO" <> '' then begin
            HRO.Get(HRSetup."Recruitment HRO");
            BCCRecepient.Add(HRO."Company E-Mail");
        end;
        EmailMessage.Create(ToRecepient, Subject, Body, true, CCRecepient, BCCRecepient);
        Mail.Send(EmailMessage);
    end;

    Procedure RejectInterviewing(CommitteeNo: Code[20])
    var
        InterviewingCommittee: Record "Interviewing Committee";
        InterviewingCommitteeMembers: Record "Interviewing Members";
        Subject: Text;
        Body: Text;
        IanSoftFactory: Codeunit IanSoftFactory;
        Emp: Record Employee;
        ToRecepient: List of [Text];
        CCRecepient: List of [Text];
        BCCRecepient: List of [Text];
        EmailMessage: Codeunit "Email Message";
        Mail: Codeunit Email;
        InterviewMemberEntries: Record "Interview Member Entries";
    begin
        Clear(ToRecepient);
        Clear(CCRecepient);
        Clear(BCCRecepient);
        //Send Email to chairperson, cc secretary and members
        InterviewingCommittee.Reset();
        InterviewingCommittee.SetRange(No, CommitteeNo);
        if not InterviewingCommittee.FindFirst() then
            Error('Interviewing Committee %1 does not exist', CommitteeNo);
        if InterviewingCommittee.Status <> InterviewingCommittee.Status::Submitted then
            Error('Interviewing Committee %1 is not in a state to be rejected', CommitteeNo);
        InterviewingCommittee.Status := InterviewingCommittee.Status::Rejected;
        InterviewingCommittee.Modify();
        InterviewMemberEntries.Reset();
        InterviewMemberEntries.SetRange("Interview No", CommitteeNo);
        if InterviewMemberEntries.FindSet() then begin
            repeat
                InterviewMemberEntries."Status" := InterviewMemberEntries.Status::Nullified;
                //InterviewMemberEntries."Rejection Comments" := 'Interviewing Committee has been rejected by the CEO';
                InterviewMemberEntries.Modify();
            until InterviewMemberEntries.Next() = 0;
        end;
        InterviewingCommitteeMembers.Reset();
        InterviewingCommitteeMembers.SetRange("Interview No", CommitteeNo);
        InterviewingCommitteeMembers.SetRange(Role, InterviewingCommitteeMembers.Role::Chairperson);
        if InterviewingCommitteeMembers.FindFirst() then begin
            Emp.Get(InterviewingCommitteeMembers."Commitee No");
            if Emp."Company E-Mail" = '' then
                Error('Chairperson %1 does not have a company email address. Please update the employee record before proceeding', Emp.FullName());
            ToRecepient.Add(Emp."Company E-Mail");
        end else
            Error('Interviewing Committee %1 does not have a chairperson assigned', CommitteeNo);
        Body := StrSubstNo('Dear %1,<br><br>The interviewing committee %2 has been rejected by the CEO. The committee members are advised to review the process and resubmit for approval.',
            Emp.FullName(), InterviewingCommittee.No);
        Body += '<br><br>Details:<br><br>';
        Body += 'Interviewing Committee No: ' + InterviewingCommittee.No + '<br>';
        Body += 'Requisition No: ' + InterviewingCommittee."Requisition No" + '<br>';
        Body += 'Job Position: ' + InterviewingCommittee."Job Description" + '<br>';
        Body += 'Requisition Reason: ' + InterviewingCommittee."Requisition Purpose" + '<br>';
        Body += 'Committee Sitting Dates: Start Date: ' + Format(InterviewingCommittee."Start Date") + '- End Date: ' + Format(InterviewingCommittee."End Date") + '<br>';
        Body += 'Committee Members: <br>';
        if InterviewingCommitteeMembers.FindSet() then begin
            repeat
                Body += InterviewingCommitteeMembers."Employee Name" + ' ' + Format(InterviewingCommitteeMembers.Role) + '<br>';
            until InterviewingCommitteeMembers.Next() = 0;
        end;
        Body += IanSoftFactory.GetHRMailFooter(true);
        Subject := StrSubstNo('Interviewing Committee %1 has been rejected', InterviewingCommittee.No);
        InterviewingCommitteeMembers.Reset();
        InterviewingCommitteeMembers.SetRange("Interview No", CommitteeNo);
        InterviewingCommitteeMembers.Setfilter(Role, '<>%1', InterviewingCommitteeMembers.Role::Chairperson);
        if InterviewingCommitteeMembers.FindSet() then begin
            repeat
                if InterviewingCommitteeMembers."Employee Name" <> '' then begin
                    Emp.Get(InterviewingCommitteeMembers."Commitee No");
                    if Emp."Company E-Mail" <> '' then
                        CCRecepient.Add(Emp."Company E-Mail");
                end;
            until InterviewingCommitteeMembers.Next() = 0;
        end;
        EmailMessage.Create(ToRecepient, Subject, Body, true, CCRecepient, BCCRecepient);
        Mail.Send(EmailMessage);
    end;

    local Procedure CheckInterviewQuestions(RequisitionNo: Code[20])
    var
        InterviewQuestion: Record "Requisition Questions";
        Weight: Decimal;
    begin
        InterviewQuestion.Reset();
        InterviewQuestion.SetRange("Requisition No", RequisitionNo);
        if InterviewQuestion.FindSet() then begin
            Weight := 0;
            repeat
                InterviewQuestion.TestField(Question);
                InterviewQuestion.TestField(Category);
                InterviewQuestion.TestField(Weight);
                Weight += InterviewQuestion.Weight;
            until InterviewQuestion.Next() = 0;
            if Weight <> 100 then
                Error('The total weight of interview questions for requisition %1 must be 100. Current total weight is %2', RequisitionNo, Weight);
        end else
            Error('You must set interview questions for the requisition %1 before proceeding', RequisitionNo);
    end;

    Procedure SuggestCandidates(RequisitionNo: Code[20])
    var
        JobApplication: Record "Job Applications";
        ApplicantsToInterview: Record "Applicants To Invite For Int.";
        ApplicantsToInterviewb: Record "Applicants To Invite For Int.";
        Interview: Record "Job Interview";
    begin
        Interview.Reset();
        Interview.SetRange("Requisition No", RequisitionNo);
        Interview.FindFirst();
        JobApplication.Reset();
        JobApplication.SetRange("Requisition No", RequisitionNo);
        JobApplication.Setfilter("Job Application status",'%1|%2|%3',JobApplication."Job Application status"::Submited,JobApplication."Job Application status"::Shortlisted, JobApplication."Job Application status"::Interview);
        if JobApplication.FindSet() then begin
            repeat
                ApplicantsToInterviewb.Reset();
                ApplicantsToInterviewb.SetRange("Interview No", Interview."Interview No");
                ApplicantsToInterviewb.SetRange("Job Application No", JobApplication."No.");
                if not ApplicantsToInterviewb.FindFirst() then begin
                    ApplicantsToInterview.Init();
                    ApplicantsToInterview."Interview No" := Interview."Interview No";
                    ApplicantsToInterview."Job Application No" := JobApplication."No.";
                    ApplicantsToInterview."Applicant Name" := JobApplication.FullName();
                    ApplicantsToInterview."Email Address" := JobApplication."E-Mail";
                    ApplicantsToInterview."Phone No" := JobApplication."Phone No.";
                    ApplicantsToInterview."ID Number" := JobApplication."National ID";
                    ApplicantsToInterview.Insert();
                end;
            until JobApplication.Next() = 0;

        end else
            Error('Could not find any job applications for requisition %1 that are in Interview status', RequisitionNo);
    end;

    Procedure GenerateInterviewSchedule(InterviewNo: Code[20])
    var
        JobInterview: Record "Job Interview";
        ApplicantsToInviteForInt: Record "Applicants To Invite For Int.";
        ApplicantsToInviteForIntb: Record "Applicants To Invite For Int.";
        Interview: Record "Job Interview";
        StartDate: Date;
        EndDate: Date;
        StartTime: Time;
        EndTime: Time;
        ApplicantEndTime: Time;
        ApplicantInterviewDate: Date;
        ApplicantStartTime: Time;
        InterviewDuration: Duration;
        InterviewBreaks: Duration;
        Factory: Codeunit IanSoftFactory;
    begin
        Interview.Reset();
        Interview.SetRange("Interview No", InterviewNo);
        Interview.FindFirst();
        StartDate := Interview."Start Date";
        EndDate := Interview."End Date";
        StartTime := Interview."Interview Start Time";
        EndTime := Interview."Interview End Time";
        // Evaluate(InterviewDuration, Format(Interview."Interview Duration"));
        // Evaluate(InterviewBreaks, Format(Interview."Interview Breaks"));
        InterviewDuration := Interview."Interview Duration";
        InterviewBreaks := Interview."Interview Breaks";
        //Generate schedule for each applicant
        ApplicantStartTime := StartTime;
        ApplicantInterviewDate := StartDate;
        ApplicantsToInviteForIntb.Reset();
        ApplicantsToInviteForIntb.SetCurrentKey("Interview Date", "To Time");
        ApplicantsToInviteForIntb.SetAscending("Interview Date", false);
        ApplicantsToInviteForIntb.SetAscending("To Time", false);
        ApplicantsToInviteForIntb.SetRange("Interview No", InterviewNo);
        ApplicantsToInviteForIntb.Setfilter("Invitation Status", '=%1', ApplicantsToInviteForIntb."Invitation Status"::Accepted);
        if ApplicantsToInviteForIntb.FindFirst() then begin
            ApplicantStartTime := ApplicantsToInviteForIntb."To Time" + InterviewBreaks; //Start time for next applicant
            ApplicantInterviewDate := ApplicantsToInviteForIntb."Interview Date";
            if ApplicantStartTime >= EndTime then begin
                ApplicantStartTime := StartTime; //Reset to start time for next day
                ApplicantInterviewDate := ApplicantInterviewDate + 1; //Next day
                //check if next day is a weekend or holiday
                while Factory.IsNonWorkingDay(ApplicantInterviewDate, false, false, false) do begin
                    ApplicantInterviewDate := ApplicantInterviewDate + 1; //Skip non-working days
                end;
            end;
        end;
        ApplicantsToInviteForInt.Reset();
        ApplicantsToInviteForInt.SetRange("Interview No", InterviewNo);
        ApplicantsToInviteForInt.Setfilter("Invitation Status", '<>%1', ApplicantsToInviteForInt."Invitation Status"::Accepted);
        if ApplicantsToInviteForInt.FindSet() then begin
            repeat
                ApplicantsToInviteForInt."Interview Date" := ApplicantInterviewDate;
                ApplicantsToInviteForInt."From Time" := ApplicantStartTime;
                ApplicantEndTime := ApplicantStartTime + InterviewDuration;
                ApplicantsToInviteForInt."To Time" := ApplicantEndTime;
                ApplicantsToInviteForInt.Modify();
                //Increment time for next applicant
                ApplicantStartTime := ApplicantEndTime + InterviewBreaks; //30 minutes interval
                if ApplicantEndTime >= EndTime then begin
                    ApplicantStartTime := StartTime; //Reset to start time for next day
                    ApplicantInterviewDate := ApplicantInterviewDate + 1; //Next day
                    //check if next day is a weekend or holiday
                    while Factory.IsNonWorkingDay(ApplicantInterviewDate, false, false, false) do begin
                        ApplicantInterviewDate := ApplicantInterviewDate + 1; //Skip non-working days
                    end;
                end;
            until ApplicantsToInviteForInt.Next() = 0;
        end else
            Error('No applicants to invite for interview %1', InterviewNo);
    end;

    procedure GenerateApplicantInterviewEntries(RequisitionNo: Code[20])
    var
        JobInterview: Record "Job Interview";
        ApplicantsToInviteForInt: Record "Applicants To Invite For Int.";
        ApplicantsToInviteForIntb: Record "Applicants To Invite For Int.";
        MemberApplicantEntries: Record "Member Applicant Entries";
        MemberApplicantEntriesb: Record "Member Applicant Entries";
        InterviewCommittee: Record "Interviewing Committee";
        InterviewCommitteeMembers: Record "Interviewing Members";
        ProfileNo: Code[20];
        JobApplication: Record "Job Applications";
        InterviewMemberEntries: Record "Interview Member Entries";
        InterviewMemberEntriesb: Record "Interview Member Entries";
        RequisitionQuestion: Record "Requisition Questions";
    begin
        CheckInterviewQuestions(RequisitionNo);
        JobInterview.Reset();
        JobInterview.SetRange("Requisition No", RequisitionNo);
        JobInterview.FindFirst();

        InterviewCommittee.Reset();
        InterviewCommittee.SetRange("Requisition No", RequisitionNo);
        InterviewCommittee.FindFirst();
        if InterviewCommittee."Approval Status" <> InterviewCommittee."Approval Status"::Approved then
            Error('Interviewing Committee for requisition %1 is not approved', RequisitionNo);
        InterviewMemberEntriesb.Reset();
        InterviewMemberEntriesb.SetRange("Interview No", JobInterview."Interview No");
        if InterviewMemberEntriesb.FindSet() then
            InterviewMemberEntriesb.DeleteAll();
        MemberApplicantEntriesb.Reset();
        MemberApplicantEntriesb.SetRange("Interview No", JobInterview."Interview No");
        if MemberApplicantEntriesb.FindSet() then
            MemberApplicantEntriesb.DeleteAll();

        ApplicantsToInviteForInt.Reset();
        ApplicantsToInviteForInt.SetRange("Interview No", JobInterview."Interview No");
        ApplicantsToInviteForInt.SetFilter("Job Application No", '<>%1', '');
        ApplicantsToInviteForInt.Setfilter("Invitation Status", '=%1|=%2', ApplicantsToInviteForInt."Invitation Status"::Sent, ApplicantsToInviteForInt."Invitation Status"::Accepted);
        if ApplicantsToInviteForInt.FindSet() then begin
            repeat
                JobApplication.Reset();
                JobApplication.SetRange("No.", ApplicantsToInviteForInt."Job Application No");
                if JobApplication.FindFirst() then
                    ProfileNo := JobApplication."Profile No"
                else
                    Error('Job Application %1 does not exist', ApplicantsToInviteForInt."Job Application No");
                InterviewCommitteeMembers.Reset();
                InterviewCommitteeMembers.SetRange("Interview No", InterviewCommittee.No);
                if InterviewCommitteeMembers.FindSet() then begin
                    repeat
                        MemberApplicantEntries.Init();
                        MemberApplicantEntries."Interview No" := InterviewCommittee.No;
                        MemberApplicantEntries.Validate("Application No", ApplicantsToInviteForInt."Job Application No");
                        MemberApplicantEntries."Member No" := InterviewCommitteeMembers."Commitee No";
                        MemberApplicantEntries."Member Name" := InterviewCommitteeMembers."Employee Name";
                        MemberApplicantEntries."Applicant Name" := JobApplication.FullName();
                        MemberApplicantEntries."Profile No" := ProfileNo;
                        MemberApplicantEntries.Insert();
                        RequisitionQuestion.Reset();
                        RequisitionQuestion.SetRange("Requisition No", RequisitionNo);
                        if RequisitionQuestion.FindSet() then begin
                            repeat
                                InterviewMemberEntries.Init();
                                InterviewMemberEntries."Interview No" := InterviewCommittee.No;
                                InterviewMemberEntries."Application No" := ApplicantsToInviteForInt."Job Application No";
                                InterviewMemberEntries."Profile No" := ProfileNo;
                                InterviewMemberEntries."Member No" := InterviewCommitteeMembers."Commitee No";
                                InterviewMemberEntries."Member Name" := InterviewCommitteeMembers."Employee Name";
                                InterviewMemberEntries."Applicant Name" := JobApplication.FullName();
                                InterviewMemberEntries."Position Description" := JobInterview."Job description";
                                InterviewMemberEntries.Question := RequisitionQuestion.Question;
                                InterviewMemberEntries.Category := RequisitionQuestion.Category;
                                InterviewMemberEntries."Maximum Score" := RequisitionQuestion.Weight;
                                InterviewMemberEntries.Status := InterviewMemberEntries.Status::New;
                                InterviewMemberEntries.Insert(true);
                            until RequisitionQuestion.Next() = 0;
                        end;
                    until InterviewCommitteeMembers.Next() = 0;
                end;
            until ApplicantsToInviteForInt.Next() = 0;
        end;
    end;

    Procedure CalculateInterviewScore(InterviewNo: Code[20])
    var
        InterviewingCommittee: Record "Interviewing Committee";
        InterviewingMembers: Record "Interviewing Members";
        MemberApplicantEntries: Record "Member Applicant Entries";
        ApplicantsToInviteForInt: Record "Applicants To Invite For Int.";
        NoofMembers: Integer;
        MemberScore: Decimal;
        JobApplication: Record "Job Applications";
        Interview: Record "Job Interview";
    begin
        InterviewingCommittee.Reset();
        InterviewingCommittee.SetRange(No, InterviewNo);
        InterviewingCommittee.FindFirst();

        Interview.Reset();
        Interview.SetRange("Requisition No", InterviewingCommittee."Requisition No");
        Interview.FindFirst();
        if InterviewingCommittee."Approval Status" <> InterviewingCommittee."Approval Status"::Approved then
            Error('Interviewing Committee %1 is not approved', InterviewNo);
        InterviewingMembers.Reset();
        InterviewingMembers.SetRange("Interview No", InterviewNo);
        if InterviewingMembers.FindSet() then
            NoofMembers := InterviewingMembers.Count()
        else
            Error('Interviewing Committee %1 does not have any members assigned', InterviewNo);
        ApplicantsToInviteForInt.Reset();
        ApplicantsToInviteForInt.SetRange("Interview No", Interview."Interview No");
        if ApplicantsToInviteForInt.FindSet() then begin
            repeat
                MemberScore := 0;
                MemberApplicantEntries.Reset();
                MemberApplicantEntries.SetRange("Interview No", InterviewNo);
                MemberApplicantEntries.SetRange("Application No", ApplicantsToInviteForInt."Job Application No");
                if MemberApplicantEntries.FindSet() then begin
                    repeat
                        MemberApplicantEntries.CalcFields("Total Score");
                        MemberScore += MemberApplicantEntries."Total Score";
                    until MemberApplicantEntries.Next() = 0;
                end;
                ApplicantsToInviteForInt."Interview Score" := MemberScore / NoofMembers; //Average score
                ApplicantsToInviteForInt.Modify();
                JobApplication.Reset();
                JobApplication.SetRange("No.", ApplicantsToInviteForInt."Job Application No");
                if JobApplication.FindFirst() then begin
                    JobApplication."Interview Score" := ApplicantsToInviteForInt."Interview Score";
                    JobApplication.Modify();
                end else
                    Error('Job Application %1 does not exist', ApplicantsToInviteForInt."Job Application No");
            until ApplicantsToInviteForInt.Next() = 0;
        end else
            Error('No applicants to invite for interview %1', InterviewNo);
    end;

    local procedure checkDueDiligenceCriteriaExists(RequisitionNo: Code[20]): Boolean
    var
        DueDiligenceCriteria: Record "Due Diligence Criteria";
    begin
        DueDiligenceCriteria.Reset();
        DueDiligenceCriteria.SetRange("Requisition No.", RequisitionNo);
        if DueDiligenceCriteria.FindFirst() then
            exit(true)
        else
            exit(false);
    end;

    Procedure SuggestDueDiligenceCandidates(RequisitionNo: Code[20])
    var
        ApplicantToInviteForInt: Record "Applicants To Invite For Int.";
        Interview: Record "Job Interview";
        DueDiligenceLine: Record "Due Diligence Lines";
        DueDiligenceLineb: Record "Due Diligence Lines";
        JobApplication: Record "Job Applications";
        DueDiligenceMatrix: Record "Due Diligence Matrix";
        DueDiligenceCriteria: Record "Due Diligence Criteria";
    begin
        Interview.Reset();
        Interview.SetRange("Requisition No", RequisitionNo);
        Interview.FindFirst();
        if not checkDueDiligenceCriteriaExists(RequisitionNo) then
            Error('Due diligence criteria for requisition %1 does not exist. Please set the criteria before proceeding', RequisitionNo);
        ApplicantToInviteForInt.Reset();
        ApplicantToInviteForInt.SetRange("Interview No", Interview."Interview No");
        ApplicantToInviteForInt.SetFilter("Interview Status", '=%1', ApplicantToInviteForInt."Interview Status"::Passed);
        if ApplicantToInviteForInt.FindSet() then begin
            repeat
                DueDiligenceLineb.Reset();
                DueDiligenceLineb.SetRange("Requisition No.", RequisitionNo);
                DueDiligenceLineb.SetRange("Job Application No.", ApplicantToInviteForInt."Job Application No");
                if not DueDiligenceLineb.FindFirst() then begin
                    DueDiligenceLine.Init();
                    DueDiligenceLine."Requisition No." := RequisitionNo;
                    DueDiligenceLine."Job Application No." := ApplicantToInviteForInt."Job Application No";
                    DueDiligenceLine."Applicant Name" := ApplicantToInviteForInt."Applicant Name";
                    if JobApplication.Get(ApplicantToInviteForInt."Job Application No") then
                        DueDiligenceLine."Applicant No." := JobApplication."Profile No";
                    DueDiligenceLine."Email Address" := ApplicantToInviteForInt."Email Address";
                    DueDiligenceLine."Phone No" := ApplicantToInviteForInt."Phone No";
                    DueDiligenceLine."ID Number" := ApplicantToInviteForInt."ID Number";
                    DueDiligenceLine.Status := DueDiligenceLine.Status::New;
                    DueDiligenceLine.Insert();
                    DueDiligenceCriteria.Reset();
                    DueDiligenceCriteria.SetRange("Requisition No.", RequisitionNo);
                    if DueDiligenceCriteria.FindSet() then begin
                        repeat
                            DueDiligenceMatrix.Init();
                            DueDiligenceMatrix."Requisition No." := RequisitionNo;
                            DueDiligenceMatrix."Job Application No." := ApplicantToInviteForInt."Job Application No";
                            DueDiligenceMatrix.Criteria := DueDiligenceCriteria.Criteria;
                            DueDiligenceMatrix.Status := DueDiligenceMatrix.Status::New;
                            DueDiligenceMatrix.Insert();
                        until DueDiligenceCriteria.Next() = 0;
                    end else
                        Error('No due diligence criteria found for requisition %1', RequisitionNo);
                end;
            until ApplicantToInviteForInt.Next() = 0;
        end else
            Error('No applicants to invite for due diligence for interview %1', Interview."Interview No");
    end;

    Procedure RunDueDiligenceReport(RequisitionNo: Code[20])
    var
        DueDiligence: Record "Requisition Due Diligence";
    begin
        DueDiligence.Reset();
        DueDiligence.SetRange("Requisition No.", RequisitionNo);
        if not DueDiligence.FindFirst() then
            Error('No due diligence records found for requisition %1', RequisitionNo);
        Report.Run(Report::"Due Diligence Report", true, true, DueDiligence);
    end;
}
