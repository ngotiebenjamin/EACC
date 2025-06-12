table 52203570 "Interview Member Entries"
{
    DrillDownPageID = "Interview Member Entries";
    LookupPageID = "Interview Member Entries";

    fields
    {
        field(1; "Interview No"; Code[20])
        {
            
        }
        field(2; "Application No"; Code[20])
        {
            
        }
        field(3; "Profile No"; Code[20])
        {
            
        }
        field(4; "Member No"; Code[20])
        {
            
        }
        field(5; "Member Name"; Text[70])
        {
            
        }
        field(6; "Applicant Name"; Text[70])
        {
            
        }
        field(7; "Position Description"; Text[100])
        {
            
        }
        field(8; Status; Option)
        {
            
            OptionCaption = 'New,Shortlisted,Nullified';
            OptionMembers = New,Shortlisted,Nullified;
        }
        field(9; Question; Text[250])
        {
            
        }
        field(10; Score; Decimal)
        {
            
            
            trigger OnValidate()
            begin
                if Score > "Maximum Score" then
                Error('Interview Score %1 cannot be more than the Maximum score is %2',Rec.Score,Rec."Maximum Score");
            end;
        }
        field(11; "Maximum Score"; Decimal)
        {
            
        }
        field(12; "Line No"; Integer)
        {
            
        }
        field(13; Rating; Text[50])
        {
            

            trigger OnLookup()
            begin
                InterviewRatings.Reset();
                if PAGE.RunModal(PAGE::"Interview Ratings", InterviewRatings) = ACTION::LookupOK then
                    Rating := InterviewRatings.Rating;
            end;

            trigger OnValidate()
            begin
                InterviewRatings.Reset();
                InterviewRatings.SetRange(Rating, Rec.Rating);
                if InterviewRatings.FindFirst() then begin
                    Score := Round("Maximum Score" * (InterviewRatings.Percentage / 100), 1, '=');
                end;
            end;
        }
        field(14; "Overall Comments"; Text[300])
        {
            
        }
        field(15;Category; Text[50])
        {
            
        }
        
    }

    keys
    {
        key(Key1; "Interview No", "Member No", "Application No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        InterviewRatings: Record "Interview Ratings";
    trigger OnInsert()
    var
        InterviewMemberEntries: Record "Interview Member Entries";
    begin
        InterviewMemberEntries.Reset();
        InterviewMemberEntries.SetRange("Interview No", Rec."Interview No");
        InterviewMemberEntries.SetRange("Member No", Rec."Member No");
        InterviewMemberEntries.SetRange("Application No", Rec."Application No");
        if InterviewMemberEntries.FindLast() then
            Rec."Line No" := InterviewMemberEntries."Line No" + 1
        else
            Rec."Line No" := 1;
    end;
}

