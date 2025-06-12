table 52203568 "Interviewing Committee"
{
    LookupPageId = "Interviewing Commitee";
    DrillDownPageId = "Interviewing Commitee";
    fields
    {
        field(1; No; Code[20])
        {
            
        }
        field(2; "Requisition No"; Code[20])
        {
            
            TableRelation = "Job Requisition"."Requisition No";

            trigger OnValidate()
            begin
                if JobRequisition.Get("Requisition No") then begin
                    "Job Code" := JobRequisition."Job Id";
                    "Job Description" := JobRequisition."Job Description";
                    "Requisition Purpose" := JobRequisition."Reasons For Requisition";
                end;
            end;
        }
        field(3; "Job Code"; Code[20])
        {
            
        }
        field(4; "Job Description"; Text[70])
        {
            
        }
        field(5; "Created By"; Code[70])
        {
            
        }
        field(6; "Created On"; DateTime)
        {
            
        }
        field(7; "No. Series"; Code[20])
        {
            
        }
        field(8; "Requisition Purpose"; Text[250])
        {
            
        }
        field(9; Status; Option)
        {
           OptionCaption = 'Draft,Submitted,Approved,Rejected,Closed';
            OptionMembers = Draft,Submitted,Approved,Rejected,Closed;
        }
        field(10; "Start Date"; Date)
        {
            
        }
        field(11; "Interview Period"; DateFormula)
        {
            

            trigger OnValidate()
            begin
                if Format("Interview Period") <> '' then begin
                    TestField("Start Date");
                    "End Date" := CalcDate("Interview Period", "End Date");
                end;
            end;
        }
        field(12; "End Date"; Date)
        {
            
        }
        field(13; "Approval Status"; Option)
        {
            OptionCaption = 'New,Pending Approval,Appointed';
            OptionMembers =New,"Pending Approval",Approved;
        }
        field(14;"No. of Members"; Integer)
        {
            FieldClass =flowfield;
            CalcFormula = count("Interviewing Members" where("Interview No"=field(No)));
        }
        field(15;Recommendation;Text[1050])
        {
            
        }
    }

    keys
    {
        key(Key1; No)
        {
        }
    }
    
    fieldgroups
    {
    }
    trigger OnInsert()
    begin
        if No = '' then
          if HumanResourcesSetup.Get() then begin
            HumanResourcesSetup.TestField("Interview Committee Nos");
             No := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Interview Committee Nos", Today, true);
        end;
    end;
    trigger OnDelete()
    begin
        if Rec."Approval Status" <> Rec."Approval Status"::New then
            Error('You cannot delete a Shortlisting Committee that has been sent for approval or has been approved.');
        if Status <> Status::Draft then
            Error('You cannot delete a Shortlisting Committee that is not in Draft status.');
    end;


    var
        JobRequisition: Record "Job Requisition";
        NoSeriesManagement: Codeunit "No. Series";
        HumanResourcesSetup: Record "Human Resources Setup";
}

