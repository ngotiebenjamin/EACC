table 52203661 "Payroll Periods"
{
    LookupPageId = "Payroll Periods";
    DrillDownPageId = "Payroll Periods";
    fields
    {
        field(1; "Period Name"; Code[50])
        {
            
        }
        field(2; "Start Date"; Date)
        {
            Caption = 'Payroll Period';
            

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
            
        }
        field(4; "Created By"; Code[100])
        {
            
        }
        field(5; "Created On"; Date)
        {
            
        }
        field(6; "Closed By"; Code[100])
        {
            
        }
        field(7; "Closed On"; Date)
        {
            
        }
        field(8; Closed; Boolean)
        {
            
        }
        field(9; "Period Month"; Integer)
        {
            
        }
        field(10; "Period Year"; Integer)
        {
            
        }
        field(11; "Opened By"; Code[70])
        {
            
        }
        field(12; Status; Option)
        {
            
            OptionCaption = 'New,Pending Approval,Approved';
            OptionMembers = New,"Pending Approval",Approved;
        }
        field(13; "Approval Opened"; Boolean)
        {
            
        }
        field(14; ShowInESS; Boolean)
        {
            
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

