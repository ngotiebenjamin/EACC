table 52203624 "Medical Adjustment Header"
{
    DataCaptionFields = "Medical Adjustments No.";

    fields
    {
        field(1; "Medical Adjustments No."; Code[20])
        {
            Editable = false;
        }
        field(2; "No. Series"; Code[10])
        {
            Editable = false;
        }
        field(3; Status; Option)
        {
            Editable = false;
            OptionCaption = 'New,Closed,Pending Approval,Approved,Rejected';
            OptionMembers = New,Closed,"Pending Approval",Approved,Rejected;
        }
        field(4; "Created By"; Code[50])
        {
            Caption = 'Created By';
            Editable = false;
            TableRelation = "User Setup";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5; "Date Created"; Date)
        {
            Caption = 'Date Created';
            Editable = false;
        }
        field(6; "Last Date Modified"; Date)
        {
            Caption = 'Last Date Modified';
            Editable = false;
        }
        field(7; "Last Modified By"; Code[50])
        {
            Editable = false;
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(8; Amount; Decimal)
        {
        }
        field(9; Type; Option)
        {
            OptionCaption = 'Positive,Negative,Opening Balance';
            OptionMembers = Positive,Negative,"Opening Balance";
        }
        field(10; Description; Text[50])
        {
        }
        field(11; "Job Group"; Code[20])
        {
        }
        field(12; "Medical Type"; Code[20])
        {
            TableRelation = "Medical Cover Types".Code;

            trigger OnValidate()
            begin
                if LeaveTypes.Get("Medical Type") then begin
                    "Medical Type Name" := LeaveTypes.Description;
                    Amount := LeaveTypes."Annual Amount";
                end;
            end;
        }
        field(13; "Medical Type Name"; Text[50])
        {
            Editable = false;
        }
    }

    keys
    {
        key(Key1; "Medical Adjustments No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TestField(Status, Status::New);
    end;

    trigger OnInsert()
    begin
        if "Medical Adjustments No." = '' then begin
            LeaveSetup.Get;
            LeaveSetup.TestField("Adjustment Nos");
            "Medical Adjustments No." := NoSeriesManagement.GetNextNo(LeaveSetup."Adjustment Nos", Today, true);
        end;

        "Created By" := UserId;
        "Date Created" := Today;
        "Last Date Modified" := Today;
        "Last Modified By" := UserId;
    end;

    trigger OnModify()
    begin
        "Last Date Modified" := Today;
        "Last Modified By" := UserId;
    end;

    var
        Employee: Record Employee;
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        LeaveTypes: Record "Medical Cover Types";
        LeaveSetup: Record "Medical Cover Setup";
}

