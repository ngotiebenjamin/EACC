table 52203429 "Applicants To Invite For Int."
{

    fields
    {
        field(1; "Interview No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Job Application No"; Code[40])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Applicant Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Email Address"; Text[40])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Phone No"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(6; "ID Number"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(7; "From Time"; Time)
        {
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if Rec."To Time" <> 0T then
                    Rec.Validate("To Time");
            end;

        }
        field(8; "To Time"; Time)
        {
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                if Rec."From Time" <> 0T then begin
                    ApplicantsToInvite.Reset();
                    ApplicantsToInvite.SetFilter("Interview No", Rec."Interview No");
                    ApplicantsToInvite.SETFILTER("Job Application No", '<>%1', Rec."Job Application No");
                    if ApplicantsToInvite.FindSet() then begin
                        repeat
                            if ((ApplicantsToInvite."From Time" <= Rec."From Time") and (ApplicantsToInvite."To Time" >= Rec."To Time")) or
                              ((ApplicantsToInvite."To Time" >= Rec."From Time") and (ApplicantsToInvite."To Time" <= Rec."To Time")) then
                                Error('%1 is already slotted for interview between %2 and %3', ApplicantsToInvite."Applicant Name",
                                        ApplicantsToInvite."From Time", ApplicantsToInvite."To Time");
                        until ApplicantsToInvite.Next = 0;
                    end;
                end;
            end;
        }
    }

    keys
    {
        key(Key1; "Interview No", "Job Application No")
        {
        }
    }

    fieldgroups
    {
    }
    var
        ApplicantsToInvite: Record "Applicants To Invite For Int.";
}

