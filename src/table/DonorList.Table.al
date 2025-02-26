table 52203476 "Donor List"
{
    DrillDownPageID = "Grant List";
    LookupPageID = "Grant List";

    fields
    {
        field(1; "Donor Code"; Code[50])
        {
        }
        field(2; "Donor Name"; Text[100])
        {
        }
        field(3; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'Active,Inactive';
            OptionMembers = Active,Inactive;
        }
        field(4; "Grant Start Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(5; "Grant End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(9; "Grant Activity"; Code[30])
        {
            DataClassification = CustomerContent;
            TableRelation = "Grant Activities";
        }
        field(10; "Grant Type"; Code[30])
        {
            DataClassification = CustomerContent;
        }
        field(11; "Grant Accountant"; Code[70])
        {
            DataClassification = CustomerContent;
            TableRelation =  "User Setup"."User ID";
            ValidateTableRelation =false;
        }
        field(12; "Principal Investigator"; Code[50])
        {
            TableRelation =  "User Setup"."User ID";
            ValidateTableRelation =false;
        }
    }

    keys
    {
        key(Key1; "Donor Code")
        {
        }
    }

    fieldgroups
    {
    }
}

