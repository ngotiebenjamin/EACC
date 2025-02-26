table 52203717 "Training Calender"
{
    LookupPageId = "Training Calender List";
    DrillDownPageId = "Training Calender List";
    fields
    {
        field(1; "Calender Code"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(3; "End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Current Period"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(5; Closed; Boolean)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(6; "Opened by"; Code[70])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(7; "Opened On"; Date)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(8; "Closed On"; Date)
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(9; "Closed By"; Code[70])
        {
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(10; "Reopened By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(11; "Reopened On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Calender Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        "Opened by" := UserId;
        "Opened On" := Today;
    end;
}

