table 52203581 "Job Interview"
{

    fields
    {
        field(1; "Interview No"; Code[20])
        {
            
            Editable = false;
        }
        field(2; "Interview Venue"; Code[20])
        {
            
        }
        field(3; "Start Date"; Date)
        {
            trigger OnValidate()
            begin
                if Factory.IsNonWorkingDay("Start Date",false,false,false) then
                    Error('The start date %1 is a non-working day.', Format("Start Date"));
            end;
        }
        field(4; "End Date"; Date)
        {
            trigger OnValidate()
            begin
                if Factory.IsNonWorkingDay("End Date",false,false,false) then
                    Error('The end date %1 is a non-working day.', Format("End Date"));
                if "Start Date" > "End Date" then
                    Error('The start date %1 cannot be greater than the end date %2.', Format("Start Date"), Format("End Date"));
            end;
        }
        field(5; "Requisition No"; Code[20])
        {
            
            TableRelation = IF (Source = CONST("Job Application")) "Job Requisition"."Requisition No" WHERE(Status = CONST(Advertised))
            ELSE IF (Source = CONST(Succession)) "Job Succession Header"."Succession No";

            trigger OnValidate()
            begin
                if "Invitation Sent" then
                    exit;
                if "Requisition No" <> xRec."Requisition No" then begin
                    ApplicantsToInviteForInt.Reset();
                    ApplicantsToInviteForInt.SetRange("Interview No", Rec."Interview No");
                    if ApplicantsToInviteForInt.FindSet then
                        ApplicantsToInviteForInt.DeleteAll;

                    if "Requisition No" <> '' then begin
                        if Source in [Source::"Job Application"] then begin
                            JobRequisition.Get("Requisition No");
                            "Job description" := JobRequisition."Job Description";
                            "Job Purpose" := JobRequisition."Role Description";
                            HrJobApplication.Reset();
                            HrJobApplication.SetRange("Requisition No", Rec."Requisition No");
                            HrJobApplication.SetRange("Job Application status", HrJobApplication."Job Application status"::Shortlisted);
                            if HrJobApplication.FindSet then begin
                                repeat
                                    ApplicantsToInviteForInt.Init;
                                    ApplicantsToInviteForInt."Interview No" := "Interview No";
                                    ApplicantsToInviteForInt."Job Application No" := HrJobApplication."No.";
                                    ApplicantsToInviteForInt."Applicant Name" := HrJobApplication."Full Name";
                                    ApplicantsToInviteForInt."Email Address" := HrJobApplication."E-Mail";
                                    ApplicantsToInviteForInt."Phone No" := HrJobApplication."Mobile Phone No.";
                                    ApplicantsToInviteForInt."ID Number" := HrJobApplication."National ID";
                                    ApplicantsToInviteForInt.Insert;
                                until HrJobApplication.Next = 0;
                            end;
                        end;
                        if Source in [Source::Succession] then begin
                            JobSuccessionLines.Reset();
                            JobSuccessionLines.SetRange("Succession No", "Requisition No");
                            if JobSuccessionLines.FindSet then begin
                                repeat
                                    SuccessionRecomendations.Reset();
                                    SuccessionRecomendations.SetRange(Recomendation, JobSuccessionLines.Recomendation);
                                    if SuccessionRecomendations.FindFirst() then
                                        if SuccessionRecomendations."Goes To Interview" then begin
                                            ApplicantsToInviteForInt.Init;
                                            ApplicantsToInviteForInt."Interview No" := "Interview No";
                                            ApplicantsToInviteForInt."Job Application No" := JobSuccessionLines."Employee No";
                                            ApplicantsToInviteForInt."Applicant Name" := JobSuccessionLines."Employee Name";
                                            Employee.Get(JobSuccessionLines."Employee No");
                                            ApplicantsToInviteForInt."Email Address" := Employee."Company E-Mail";
                                            ApplicantsToInviteForInt."Phone No" := Employee."Phone No.";
                                            ApplicantsToInviteForInt."ID Number" := Employee."National ID";
                                            ApplicantsToInviteForInt.Insert;

                                            HrJobApplication.Init;
                                            HrJobApplication.TransferFields(Employee);
                                            HrJobApplication.Insert;
                                        end;
                                until JobSuccessionLines.Next = 0;
                            end;
                        end;
                    end;
                end;
            end;
        }
        field(6; "No. Series"; Code[20])
        {
            
        }
        field(7; "Interview Date"; Date)
        {
            
        }
        field(8; "Created By"; Code[70])
        {
            
        }
        field(9; "Create On"; Date)
        {
            
        }
        field(10; "Invitation Sent"; Boolean)
        {
            
        }
        field(11; Source; Option)
        {
            
            OptionCaption = ' ,Job Application,Succession';
            OptionMembers = " ","Job Application",Succession;
        }
        field(12; "Is Virtual"; Boolean)
        {
            
        }
        field(13; "Job Purpose"; Text[250])
        {
            
        }
        field(14; "Job description"; Text[100])
        {
            
        }
        field(15; "Interview Venue Type"; Enum "Meeting Type")
        {
            
            trigger OnValidate()
            begin
                if Rec."Interview Venue Type" = Rec."Interview Venue Type"::Virtual then
                Rec.Validate("Is Virtual",true);
            end;
        }
        field(16;"Interview Duration"; Duration)
        {
        
           
        }
        field(17;"Interview Start Time"; Time)
        {
            
        }
        field(18;"Interview End Time"; Time)
        {
            
        }
        field(19;"Interview Breaks"; Duration)
        {
            
        }
    }

    keys
    {
        key(Key1; "Interview No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin

        if "Interview No" = '' then begin
            HumanResourcesSetup.Get;
            HumanResourcesSetup.TestField("Interview Nos");
            "Interview No" := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Interview Nos", Today, true);
        end;

        "Create On" := Today;
        "Created By" := UserId;
    end;

    var
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        ApplicantsToInviteForInt: Record "Applicants To Invite For Int.";
        HrJobApplication: Record "Job Applications";
        JobSuccessionHeader: Record "Job Succession Header";
        SuccessionRecomendations: Record "Succession Recomendations";
        JobSuccessionLines: Record "Job Succession Lines";
        Employee: Record Employee;
        JobRequisition: Record "Job Requisition";
        Factory: Codeunit IanSoftFactory;
}

