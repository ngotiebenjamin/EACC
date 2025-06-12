table 52203693 "Shortlist Member Entries"
{
    DrillDownPageID = "Shortlist Member Entries";
    LookupPageID = "Shortlist Member Entries";

    fields
    {
        field(1; "Shortlist No"; Code[20])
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
            TableRelation = "Shortlisting Members"."Commitee No" where("ShortList No" = field("Shortlist No"));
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
            
            OptionCaption = 'New,Meets Criteria,Does Not Meet Criteria,Nullified';
            OptionMembers = New,Shortlisted,"Not Shortlisted",Nullified;
        }
        field(9; "Rejection Comments"; Text[250])
        {
            
            TableRelation = "Shortlist Comment";
        }
        field(10; Preference; Text[50])
        {
            
            TableRelation = "Shortlist Preference"."Interview Preference";

            trigger OnValidate()
            begin
                if ShortlistPreference.Get(Preference) then
                    Sequence := ShortlistPreference.Sequence;
            end;
        }
        field(11; Sequence; Integer)
        {
            
        }
        field(12;"Stage Code"; Code[20])
        {
           // TableRelation = "Recruitment Stage"."Recruitement Stage" where("Is Shortlisting" = const(true));
        }
    }

    keys
    {
        key(Key1; "Shortlist No", "Application No", "Member No","Stage Code")
        {
        }
    }

    fieldgroups
    {
    }

    var
        ShortlistPreference: Record "Shortlist Preference";
}

