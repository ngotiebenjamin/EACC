table 52203635 "Member Applicant Entries"
{

    fields
    {
        field(1; "Interview No"; Code[20])
        {
            
        }
        field(2; "Member No"; Code[20])
        {
            
        }
        field(3; "Application No"; Code[20])
        {
            
        }
        field(4; "Applicant Name"; Text[100])
        {
            
        }
        field(5; "Profile No"; Code[20])
        {
            
        }
        field(6; "Member Name"; Text[100])
        {
            
        }
        field(7;"Total Score"; Decimal)
        {
            fieldclass = FlowField;
            CalcFormula = Sum("Interview Member Entries"."Score" where("Interview No" = field("Interview No"), "Member No" = field("Member No"), "Application No" = field("Application No")));
        }
        // field(8;"Maximum Score"; Decimal)
        // {
        //     fieldclass = FlowField;
        //     CalcFormula = Sum("Interview Member Entries"."Maximum Score" where("Interview No" = field("Interview No"), "Member No" = field("Member No"), "Application No" = field("Application No")));
        // }
        
    }

    keys
    {
        key(Key1; "Interview No", "Member No", "Application No")
        {
        }
    }

    fieldgroups
    {
    }
}

