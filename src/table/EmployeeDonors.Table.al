table 52203496 "Employee Donors"
{
    DrillDownPageID = "Employee Donors";
    LookupPageID = "Employee Donors";

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Donor Code"; Code[50])
        {
            Caption = 'Grant Code';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                // IF Donors.GET("Donor Code") THEN
                //  "Donor Name":=Donors.Name
                // ELSE
                //  "Donor Name":='';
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
        field(13; "Contract Grant End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(14; "Contract Grant Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(15; "Future Grant"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Employee No", "Donor Code", "Contract Line No", "Contract Code")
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

