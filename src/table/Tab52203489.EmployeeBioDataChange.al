table 52203489 "Employee Bio Data Change"
{

    fields
    {
        field(1; "Change No."; Code[20])
        {
            
        }
        field(2; "Employee No."; Code[20])
        {
            
        }
        field(3; "Phone Number"; Code[30])
        {
            
        }
        field(4; "Personal E-mail"; Text[50])
        {
            
        }
        field(5; "Line No."; Integer)
        {
            AutoIncrement = true;
            
        }
        field(6; "Passport No"; Code[15])
        {
            
        }
        field(7; Status; Option)
        {
            
            OptionCaption = 'New,Current';
            OptionMembers = New,Current;
        }
        field(8; "Physical Address"; Text[100])
        {
            
        }
    }

    keys
    {
        key(Key1; "Change No.", "Line No.")
        {
        }
    }

    fieldgroups
    {
    }
}

