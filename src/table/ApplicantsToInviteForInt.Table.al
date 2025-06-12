table 52203429 "Applicants To Invite For Int."
{

    fields
    {
        field(1; "Interview No"; Code[20])
        {

        }
        field(2; "Job Application No"; Code[40])
        {

        }
        field(3; "Applicant Name"; Text[100])
        {

        }
        field(4; "Email Address"; Text[40])
        {

        }
        field(5; "Phone No"; Code[50])
        {

        }
        field(6; "ID Number"; Code[50])
        {

        }
        field(7; "From Time"; Time)
        {

            trigger OnValidate()
            begin
                if Rec."To Time" <> 0T then
                    Rec.Validate("To Time");
            end;

        }
        field(8; "To Time"; Time)
        {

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
        field(9; "Interview Date"; Date)
        {
            trigger OnValidate()
            var
                JobInterview: Record "Job Interview";
            begin
                if JobInterview.Get(Rec."Interview No") then begin
                    if Rec."Interview Date" <> 0D then begin
                        if Rec."Interview Date" < JobInterview."Start Date" then
                            Error('Interview Date cannot be before the Start Date of the Interview committee sitting Dates');
                        if Rec."Interview Date" > JobInterview."End Date" then
                            Error('Interview Date cannot be after the End Date of the Interview committee sitting Dates');
                    end;
                end;
            end;
        }
        field(10;"Invitation Status";Option)
        {
            OptionMembers = Pending,Sent,Accepted,Declined;
            OptionCaption = 'Pending,Sent,Accepted,Declined';
        }
        field(11;"Interview Score"; Decimal)
        {
            Editable = false;
        }
        field(12;"Interview Status"; Option)
        {
            OptionMembers = New,Passed,Failed,Nullified;
            OptionCaption = ' ,Passed,Failed,Nullified';
        }
        field(13;Recommended; Boolean)
        {
            Caption = 'Recommended';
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

