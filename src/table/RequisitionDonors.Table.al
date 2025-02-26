table 52203680 "Requisition Donors"
{
    DrillDownPageID = "Requisition Grants";
    LookupPageID = "Requisition Grants";

    fields
    {
        field(1; "Requisition No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Donor Code"; Code[50])
        {
            Caption = 'Grant Code';
            DataClassification = CustomerContent;
            TableRelation = "Donor List"."Donor Code";

            trigger OnValidate()
            begin
                if Donors.Get("Donor Code") then begin
                    "Donor Name" := Donors."Donor Name";
                    "Grant Type" := Donors."Grant Type";
                    "Grant Start Date" := Donors."Grant Start Date";
                    "Grant End Date" := Donors."Grant End Date";
                end else
                    "Donor Name" := '';
            end;
        }
        field(3; "Donor Name"; Text[100])
        {
            Caption = 'Grant Name';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(4; Percentage; Decimal)
        {
            DataClassification = CustomerContent;
            MaxValue = 100;
            trigger OnValidate()
            begin
                if Percentage > 100 then
                Error('% cannot be more than 100 %');
            end;
        }
        field(5; "Contract Line No"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Contract Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Grant Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(8; "Grant End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(9; "Grant Activity"; Code[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "Grant Activities"."Grant Activity";
        }
        field(10; "Grant Type"; Code[30])
        {
            DataClassification = CustomerContent;
        }
        field(11; "Grant Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = ' ,Active,Expired,Inactive';
            OptionMembers = " ",Active,Expired,Inactive;
        }
        field(12; "System Inserted"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(13; LineNo; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Requisition No", LineNo)
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        Percentage := 100;
        "Grant Status" := "Grant Status"::Active;
        Validate("Donor Code");
    end;

    var
        Donors: Record "Donor List";
}

