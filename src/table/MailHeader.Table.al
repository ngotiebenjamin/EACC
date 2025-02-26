table 52203621 "Mail Header"
{

    fields
    {
        field(1; No; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(3; Subject; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Mail Body"; Text[1000])
        {
            DataClassification = CustomerContent;
        }
        field(5; Sent; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Created On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(7; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Sent On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(9; "Sent By"; Code[70])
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
        if No = '' then begin
            HumanResourcesSetup.Get;
            HumanResourcesSetup.TestField("Mail Nos.");
            No := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Mail Nos.", Today, true);
        end;

        "Created On" := CreateDateTime(Today, Time);
        "Created By" := UserId;
    end;

    var
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
}

