codeunit 52203507 "Appraisal Period Management"
{
    trigger OnRun()
    begin
        MoveSupervisor1TargetSettingAppraisalToSupervisor2();
        CloseTargetSettingAppraisal();
        MoveSupervisorOneAppraisalToSupervisorTwo();
        ApproveAppraisal();
        MoveAgreementToSupervisor();
    end;

    local Procedure MoveSupervisor1TargetSettingAppraisalToSupervisor2()
    var
        AppraisalHeader: Record "Appraisal Header";
        AppraisalPeriod: Record "Appraisal Calender";
        HumanResourcesSetup: Record "Human Resources Setup";
        SubmissionDate: Date;
        DeadlineDate: Date;
        AppraisalStatusChange: Codeunit "Appraisal Status Change";
        begin
            HumanResourcesSetup.Get();
            AppraisalHeader.Reset();
            AppraisalHeader.SetRange("Goal Setting Status", AppraisalHeader."Goal Setting Status"::"Supervisor Level");
            if AppraisalHeader.FindSet() then begin
                repeat
                SubmissionDate := DT2Date(AppraisalHeader."Objective Submition");
                DeadlineDate := CalcDate(HumanResourcesSetup."Sup One Target Setting Period",SubmissionDate);
                if DeadlineDate < Today then begin
                    AppraisalHeader."GS Supervisor One Comments" := 'Supervisor not responsive';
                    AppraisalHeader.Modify();
                    AppraisalStatusChange.IanSendGoalSettingToOverview(AppraisalHeader."Appraisal No", AppraisalHeader."Employee No",FALSE,'');
                end;
                until AppraisalHeader.Next() = 0;
            end;

        end;

        local Procedure CloseTargetSettingAppraisal()
        var
            AppraisalHeader: Record "Appraisal Header";
            HumanResourcesSetup: Record "Human Resources Setup";
            AppraisalStatusChange: Codeunit "Appraisal Status Change";
             DeadlineDate: Date;
             SubmissionDate: Date;
        begin
            HumanResourcesSetup.Get();
            AppraisalHeader.Reset();
            AppraisalHeader.SetRange("Goal Setting Status", AppraisalHeader."Goal Setting Status"::"Supervisor Two");
            if AppraisalHeader.FindSet() then begin
                repeat
                    SubmissionDate := DT2Date(AppraisalHeader."Objective Line Approval");
                    DeadlineDate := CalcDate(HumanResourcesSetup."Sup Two Target Setting Period", SubmissionDate);
                    if DeadlineDate < Today then begin
                        AppraisalHeader."GS Supervisor Two Comments" := 'Supervisor Two not responsive';
                        AppraisalHeader.Modify();
                        AppraisalStatusChange.IanApproveGoalSetting(AppraisalHeader."Appraisal No", AppraisalHeader."Employee No", FALSE);
                    end;
                until AppraisalHeader.Next() = 0;
            end;
        end;

        local Procedure MoveSupervisorOneAppraisalToSupervisorTwo()
        var
            AppraisalHeader: Record "Appraisal Header";
            HumanResourcesSetup: Record "Human Resources Setup";
            AppraisalStatusChange: Codeunit "Appraisal Status Change";
            SubmissionDate: Date;
            DeadlineDate: Date;
            KPIs: Record "Employee Appraisal KPIs";
            Behaviours: Record "Employee Appraisal Behaviour";
        begin
            HumanResourcesSetup.Get();
            AppraisalHeader.Reset();
            AppraisalHeader.SetRange("EY Appraisal Status", AppraisalHeader."EY Appraisal Status"::"Supervisor Level");
            if AppraisalHeader.FindSet() then begin
                repeat
                    SubmissionDate := DT2Date(AppraisalHeader."End Year Submition");
                    DeadlineDate := CalcDate(HumanResourcesSetup."Sup One Appraisal Period", SubmissionDate);
                    if DeadlineDate < Today then begin
                        AppraisalHeader."Supervisor Two Comments" := 'Supervisor not responsive';
                        AppraisalHeader.Modify();
                        KPIs.Reset();
                        KPIs.SetRange("Appraisal No", AppraisalHeader."Appraisal No");
                        KPIs.SetRange("Employee No", AppraisalHeader."Employee No");
                        if KPIs.FindSet() then begin
                            repeat
                            if KPIs."KPI Score" = 0 then
                                KPIs.Validate("KPI Score",KPIs."Appraisee Score");
                                IF KPIs."End Year Supervisor Comments" = '' THEN
                                    KPIs."End Year Supervisor Comments" := 'Supervisor not responsive';
                                KPIs.Modify();
                            until KPIs.Next() = 0;
                        end;
                        Behaviours.Reset();
                        Behaviours.SetRange("Appraisal Code", AppraisalHeader."Appraisal No");
                        Behaviours.SetRange("Employee No", AppraisalHeader."Employee No");
                        if Behaviours.FindSet() then begin
                            repeat
                                if Behaviours."Agreed Rating" = 0 then
                                    Behaviours.Validate("Behaviour Score",Behaviours."Appraisee Score");
                                IF Behaviours."Overall Remarks" = '' THEN
                                    Behaviours."Overall Remarks" := 'Supervisor not responsive';
                                Behaviours.Modify();
                            until Behaviours.Next() = 0;
                        end;
                        AppraisalStatusChange.IanSendEYAppraisalToOverview(AppraisalHeader."Appraisal No", AppraisalHeader."Employee No", FALSE, '');
                    end;
                until AppraisalHeader.Next() = 0;
            end;
        end;

        Procedure ApproveAppraisal()
        var
            AppraisalHeader: Record "Appraisal Header";
            HumanResourcesSetup: Record "Human Resources Setup";
            AppraisalStatusChange: Codeunit "Appraisal Status Change";
            SubmissionDate: Date;
            DeadlineDate: Date;
            begin
            HumanResourcesSetup.Get();
            AppraisalHeader.Reset();
            AppraisalHeader.SetRange("EY Appraisal Status", AppraisalHeader."EY Appraisal Status"::"Supervisor Two");
            if AppraisalHeader.FindSet() then begin
                repeat
                    SubmissionDate := DT2Date(AppraisalHeader."End Year Line Approval");
                    DeadlineDate := CalcDate(HumanResourcesSetup."Sup Two Appraisal Period", SubmissionDate);
                    if DeadlineDate < Today then begin
                        AppraisalHeader."Supervisor Two Comments" := 'Supervisor Two not responsive';
                        AppraisalHeader.Modify();
                        AppraisalStatusChange.IanApproveEYAppraisal(AppraisalHeader."Appraisal No", AppraisalHeader."Employee No", FALSE,'');
                    end;
                until AppraisalHeader.Next() = 0;
            end;
            End;

            local Procedure MoveAgreementToSupervisor()
            var
                AppraisalHeader: Record "Appraisal Header";
                HumanResourcesSetup: Record "Human Resources Setup";
                AppraisalStatusChange: Codeunit "Appraisal Status Change";
                SubmissionDate: Date;
                DeadlineDate: Date;
                begin
                HumanResourcesSetup.Get();
                AppraisalHeader.Reset();
                AppraisalHeader.SetRange("EY Appraisal Status", AppraisalHeader."EY Appraisal Status"::"Agreement Level");
                if AppraisalHeader.FindSet() then begin
                    repeat
                        SubmissionDate := DT2Date(AppraisalHeader."EY Submission for Agreement");
                        DeadlineDate := CalcDate(HumanResourcesSetup."Sup Two Appraisal Period", SubmissionDate);
                        if DeadlineDate < Today then begin
                            AppraisalHeader."Agreement Comments" := 'Employee [Agreement] not responsive';
                            AppraisalHeader.Modify();
                            AppraisalStatusChange.IanSendEYAppraisaBackToLineManager(AppraisalHeader."Appraisal No", AppraisalHeader."Employee No", FALSE, '','');
                        end;
                    until AppraisalHeader.Next() = 0;
                end;
                end;
}
