table 52203813 "Requisition Due Diligence"
{
    Caption = 'Requisition Due Diligence';
    DataClassification = ToBeClassified;
    
    fields
    {
        field(1; "Requisition No."; Code[20])
        {
            Editable = false;
            Caption = 'Requisition No.';
            trigger OnValidate()
            var
                JobRequisition: Record "Job Requisition";
                begin
                    if JobRequisition.Get("Requisition No.") then begin
                        "Job Code" := JobRequisition."Job Id";
                        "Job Description" := JobRequisition."Job Description";
                        "Requisition Purpose" := JobRequisition."Reasons For Requisition";
                        // "Start Date" := JobRequisition."Start Date";
                        // "End Date" := JobRequisition."End Date";
                    end;
                end;
        }
        field(2; "Job Code"; Code[20])
        {
            Editable = false;
            Caption = 'Job Code';
        }
        field(3; "Job Description"; Text[70])
        {
            Editable = false;
            Caption = 'Job Description';
        }
        field(4; "Requisition Purpose"; Text[250])
        {
            Editable = false;
            Caption = 'Requisition Purpose';
        }
        field(5; "Start Date"; Date)
        {
            Caption = 'Start Date';
        }
        field(6; "End Date"; Date)
        {
            Caption = 'End Date';
        }
    }
    keys
    {
        key(PK; "Requisition No.")
        {
            Clustered = true;
        }
    }
}
