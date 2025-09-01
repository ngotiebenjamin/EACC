table 52203552 "Hr Trainers"
{
    DrillDownPageID = "Hr Trainers";
    LookupPageID = "Hr Trainers";

    fields
    {
        field(1; No; Code[20])
        {
            
        }
        field(2; Name; Text[100])
        {
            
        }
        field(3; Address; Text[100])
        {
            
        }
        field(4; "Postal Code"; Code[30])
        {
            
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
            
        }
        field(6; "E-Mail"; Text[30])
        {
            
        }
        field(7; "Phone No"; Code[30])
        {
            
        }
        field(8; "Physical Location"; Text[70])
        {
            
        }
        field(9; "Contact Person"; Text[70])
        {
            
        }
        field(10; "Contact Person Phone No"; Code[30])
        {
            
        }
        field(11; "Contact Person E-mail"; Text[70])
        {
            
        }
        field(12; "No. Series"; Code[20])
        {
            
        }
        field(13; "Created By"; Code[70])
        {
            
        }
        field(14; "Created On"; Date)
        {
            
        }
        field(15; "Last Modified Date"; Date)
        {
            
        }
        field(16;"Vendor No.";Code[20])
        {
            TableRelation = Vendor;
            trigger OnValidate()
            var
                Vendor: Record Vendor;
            begin
                Vendor.Reset();
                Vendor.SetRange("No.", "Vendor No.");
                if Vendor.FindFirst() then begin
                    Name := Vendor.Name;
                    Address := Vendor.Address;
                    "Postal Code" := Vendor."Post Code";
                    City := Vendor.City;
                    "E-Mail" := Vendor."E-Mail";
                    "Phone No" := Vendor."Phone No.";
                end;
            end;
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

