table 52203566 "Induction Schedule Header"
{

    fields
    {
        field(1; No; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Schedule Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(3; "Schedule End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Created On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(6; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(7; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Initiated';
            OptionMembers = New,Initiated;
        }
        field(8; "Initiated By"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(9; "Initiated On"; DateTime)
        {
            DataClassification = CustomerContent;
        }
        field(10; "Induction Period"; Code[50])
        {
            DataClassification = CustomerContent;
            TableRelation = "Induction Calender"."Calender Code";

            trigger OnValidate()
            begin
                if InductionCalender.Get("Induction Period") then
                    "Induction Period Description" := InductionCalender."Calender Description";
            end;
        }
        field(11; "Induction Period Description"; Text[100])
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

    var
        InductionCalender: Record "Induction Calender";
}

