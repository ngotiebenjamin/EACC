table 52203552 "Hr Trainers"
{
    DrillDownPageID = "Hr Trainers";
    LookupPageID = "Hr Trainers";

    fields
    {
        field(1; No; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; Name; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(3; Address; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(4; "Postal Code"; Code[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "Post Code".Code;

            trigger OnValidate()
            begin
                PostCode.Reset();
                PostCode.SetRange(Code, "Postal Code");
                if PostCode.FindFirst() then begin
                    City := PostCode.City;
                end;
            end;
        }
        field(5; City; Code[40])
        {
            DataClassification = CustomerContent;
        }
        field(6; "E-Mail"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Phone No"; Code[30])
        {
            DataClassification = CustomerContent;
        }
        field(8; "Physical Location"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(9; "Contact Person"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(10; "Contact Person Phone No"; Code[30])
        {
            DataClassification = CustomerContent;
        }
        field(11; "Contact Person E-mail"; Text[70])
        {
            DataClassification = CustomerContent;
        }
        field(12; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(13; "Created By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(14; "Created On"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(15; "Last Modified Date"; Date)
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
            HumanResourcesSetup.TestField("Trainers Nos");
            No := NoSeriesManagement.GetNextNo(HumanResourcesSetup."Trainers Nos", Today, true);
        end;
    end;

    var
        HumanResourcesSetup: Record "Human Resources Setup";
        NoSeriesManagement: Codeunit "No. Series";
        TrainingNeed: Record "Training Need";
        Vendor: Record Vendor;
        TrainingCalender: Record "Training Calender";
        PostCode: Record "Post Code";
}

