table 52203515 "Employee Referees"
{
    LookupPageId = "Employee Referees";
    DrillDownPageId = "Employee Referees";
    fields
    {
        field(1; "Employee No"; Code[20])
        {
            
        }
        field(2; "First Name"; Text[50])
        {
            
        }
        field(3; "Middle Name"; Text[50])
        {
            
        }
        field(4; "Last Name"; Text[50])
        {
            
        }
        field(5; Instituition; Text[100])
        {
            
        }
        field(6; Position; Text[50])
        {
            
        }
        field(7; Email; Text[50])
        {
            
        }
        field(8; "Phone No."; Code[15])
        {
            
        }
        field(9; "Line No"; Integer)
        {
            AutoIncrement = true;
            Caption = 'Line No.';
        }
    }

    keys
    {
        key(Key1; "Employee No", "Line No")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(Brick;
            "Employee No",
            "First Name",
            "Middle Name",
            "Last Name",
            Instituition,
            Position,
            Email)
            {

            }
        fieldgroup(Dropdown;
            "Employee No",
            "First Name",
            "Middle Name",
            "Last Name",
            Instituition,
            Position,
            Email,
            "Phone No.")
            {

            }
    }
    trigger OnInsert()
    var
    EmpReferee: Record "Employee Referees";
    begin
        EmpReferee.Reset();
        EmpReferee.SetRange("Employee No", Rec."Employee No");
        if EmpReferee.FindLast() then
            Rec."Line No" := EmpReferee."Line No" + 1
        else
            Rec."Line No" := 1;
    end;
}

