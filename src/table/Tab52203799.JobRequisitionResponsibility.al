table 52203799 "Job Requisition Responsibility"
{
    Caption = 'Job Requisition Responsibility';
    
    
    fields
    {
        field(1;"Requisition No";Code[20])
        {
            
            Editable = false;
        }
        field(2; "Job ID"; Code[50])
        {
            
            Editable = false;
        }
        field(3; "Responsibility Description"; Text[250])
        {
            
        }
        field(4; "Line No"; Integer)
        {
            AutoIncrement = true;
            
        }
    }

    keys
    {
        key(Key1; "Requisition No","Job ID", "Line No")
        {
        }
    }

    fieldgroups
    {
    }
}

