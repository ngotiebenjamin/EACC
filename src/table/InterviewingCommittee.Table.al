table 52203568 "Interviewing Committee"
{

    fields
    {
        field(1; No; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Requisition No"; Code[20])
        {
            DataClassification = CustomerContent;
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
            DataClassification = CustomerContent;
        }
        field(4; "Job Description"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Created On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(7; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Requisition Purpose"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(9; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Closed';
            OptionMembers = New,Closed;
        }
        field(10; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(11; "Interview Period"; DateFormula)
        {
            DataClassification = CustomerContent;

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
            DataClassification = CustomerContent;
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


    var
        JobRequisition: Record "Job Requisition";
        NoSeriesManagement: Codeunit "No. Series";
        HumanResourcesSetup: Record "Human Resources Setup";
}

