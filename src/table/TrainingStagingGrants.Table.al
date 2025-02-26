table 52203730 "Training Staging Grants"
{
    DrillDownPageID = "Requisition Grants";
    LookupPageID = "Requisition Grants";

    fields
    {
        field(1; "Application No"; Code[20])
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
                    //   "Grant Type":=Donors."Grant Type";
                    //   "Grant Start Date":=Donors."Grant Start Date";
                    //   "Grant End Date":=Donors."Grant End Date";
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
        }
        field(13; LineNo; Integer)
        {
            AutoIncrement = true;
            DataClassification = CustomerContent;
        }
        field(14; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
            TableRelation = Employee."No.";
        }
    }

    keys
    {
        key(Key1; LineNo, "Application No", "Employee No")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        Percentage := 100;
        //"Grant Status":="Grant Status"::Active;
        Validate("Donor Code");
    end;

    var
        Donors: Record "Donor List";
}

