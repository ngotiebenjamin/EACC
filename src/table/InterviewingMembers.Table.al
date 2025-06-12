table 52203569 "Interviewing Members"
{

    fields
    {
        field(1; "Interview No"; Code[20])
        {
            
        }
        field(2; "Commitee No"; Code[20])
        {
            
            TableRelation = Employee."No.";

            trigger OnValidate()
            var
            InterviewingCommittee: Record "Interviewing Committee";
            ConfirmManagement: Codeunit "Confirm Management";
            begin
                InterviewingCommittee.Reset();
                InterviewingCommittee.SetRange(No, "Interview No");
                if InterviewingCommittee.FindFirst() then begin
                    if InterviewingCommittee.Status = InterviewingCommittee.Status::Approved then begin
                        if not ConfirmManagement.GetResponseOrDefault(StrSubstNo('The committee for interview %1 has already been approved. Do you want to continue and change member?', "Interview No"),
                            false) then
                            if Rec."Commitee No" <> '' then
                            Rec."Commitee No" := xRec."Commitee No"
                            else
                             Rec.Delete();
                        exit;
                    end;
                end;
                if Employee.Get("Commitee No") then begin
                    Designation := Employee."Job Description";
                    "Employee Name" := Employee.FullName();
                end;
            end;
        }
        field(3; "Employee Name"; Text[70])
        {
            
        }
        field(4; Status; Option)
        {
            OptionCaption = 'New,In Progress,Submited';
            OptionMembers = New,"In Progress",Submited;
        }
        field(5;Role;Enum "Committee Role")
        {
            Caption = 'Role';
        }
        field(6; Designation; Text[100])
        {
            Caption = 'Designation';
        }
        
    }

    keys
    {
        key(Key1; "Interview No", "Commitee No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        Employee: Record Employee;
}

