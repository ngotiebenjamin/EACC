table 52203570 "Interview Member Entries"
{
    DrillDownPageID = "Interview Member Entries";
    LookupPageID = "Interview Member Entries";

    fields
    {
        field(1; "Interview No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Applicant No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Profile No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Member No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Member Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(6; "Applicant Name"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Position Description"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(8; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Shortlisted,Rejected';
            OptionMembers = New,Shortlisted,Rejected;
        }
        field(9; Question; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(10; Score; Decimal)
        {
            DataClassification = CustomerContent;
            
            trigger OnValidate()
            begin
                if Score > "Maximum Score" then
                Error('Maximum score is %1',Rec."Maximum Score");
            end;
        }
        field(11; "Maximum Score"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(12; "Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(13; Rating; Text[50])
        {
            DataClassification = CustomerContent;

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
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Interview No", "Member No", "Applicant No", "Line No")
        {
        }
    }

    fieldgroups
    {
    }

    var
        InterviewRatings: Record "Interview Ratings";
}

