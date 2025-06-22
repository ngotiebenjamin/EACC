table 52203661 "Payroll Periods"
{
    LookupPageId = "Payroll Periods";
    DrillDownPageId = "Payroll Periods";
    fields
    {
        field(1; "Period Name"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Start Date"; Date)
        {
            Caption = 'Payroll Period';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                /*
                IF "Start Date"=0D THEN
                  EXIT;
                IF CALCDATE('CM',"Start Date")<>"Start Date" THEN
                  ERROR('Start date must be the begining of the month');
                  */

            end;
        }
        field(3; "End Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Created By"; Code[100])
        {
            DataClassification = CustomerContent;
        }
        field(5; "Created On"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(6; "Closed By"; Code[100])
        {
            DataClassification = CustomerContent;
        }
        field(7; "Closed On"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(8; Closed; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(9; "Period Month"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(10; "Period Year"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(11; "Opened By"; Code[70])
        {
            DataClassification = CustomerContent;
        }
        field(12; Status; Option)
        {
            DataClassification = CustomerContent;
            OptionCaption = 'New,Pending Approval,Approved';
            OptionMembers = New,"Pending Approval",Approved;
        }
        field(13; "Approval Opened"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(14; ShowInESS; Boolean)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Start Date")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(Brick;"Period Name","Start Date")
        {

        }
        fieldgroup(DropDown;"Period Name","Start Date")
        {
            
        }
    }
}

